import Foundation
import Observation

struct FarslopeVerifiedPlan {
    let snapshot: FarslopeRemotePlan
    let notebook: FarslopeNotebook

    init(_ snapshot: FarslopeRemotePlan) throws {
        guard let plan = try? JSONDecoder().decode(FarslopeNotebook.self, from: snapshot.data),
              plan.hasStarted, abs(plan.anchor.timeIntervalSinceReferenceDate) < 100_000_000_000,
              (1...FarslopeBaseline.maximumYears).contains(plan.baseline.years),
              (-1e9...1e9).contains(plan.baseline.openingCapital),
              (0...1e6).contains(plan.baseline.monthlyIncome), (0...1e6).contains(plan.baseline.monthlySpending),
              (-25...25).contains(plan.baseline.annualReturn), (-10...25).contains(plan.baseline.annualCostGrowth),
              Set(plan.goals.map(\.id)).count == plan.goals.count,
              Set(plan.scenarios.map(\.id)).count == plan.scenarios.count,
              plan.goals.allSatisfy({ goal in
                  (1...360).contains(goal.month) && (1...60).contains(goal.title.count)
                      && goal.amount > 0 && goal.amount <= 1e9
              }),
              plan.scenarios.allSatisfy({ scenario in
                  (1...60).contains(scenario.title.count) && !scenario.changes.isEmpty
                      && Set(scenario.changes.map(\.id)).count == scenario.changes.count
                      && scenario.changes.allSatisfy {
                          (1...360).contains($0.month) && (0...360).contains($0.duration)
                              && abs($0.incomeDelta) <= 1e6 && abs($0.spendingDelta) <= 1e6
                              && (0...1e9).contains($0.upfrontCost)
                      }
              }) else { throw FarslopeCloudError.damaged }
        self.snapshot = snapshot
        notebook = plan
    }
}

@MainActor @Observable
final class FarslopeSync {
    let client: FarslopeCloudClient
    var busy = false
    var failure: FarslopeCloudError?
    var conflict: FarslopeVerifiedPlan?
    var replacementID = UUID()

    @ObservationIgnored var active = false
    @ObservationIgnored var editing = false
    @ObservationIgnored var scheduled: Task<Void, Never>?
    @ObservationIgnored var attempts = 0

    init(client: FarslopeCloudClient) { self.client = client }
}

extension FarslopeWorkspace {
    var syncNeedsAttention: Bool {
        cloud.conflict != nil || connection?.isCurrentServer == false || connection?.deletionRequested == true
            || (!syncDisabled && cloud.failure != nil)
    }

    var syncStatus: String {
        if cloud.busy { return "Syncing…" }
        if cloud.conflict != nil { return "Choose a version" }
        if connection?.isCurrentServer == false { return "Previous server" }
        if connection?.deletionRequested == true { return "Deletion not confirmed" }
        if syncDisabled { return "On this device" }
        if cloud.failure?.retryDelay != nil { return "Waiting to retry" }
        if cloud.failure != nil { return "Sync paused" }
        guard let connection else { return "Sync pending" }
        return connection.pending ? "Changes pending" : "Up to date"
    }

    private var canSync: Bool {
        guard notebook.hasStarted, !syncDisabled, cloud.conflict == nil else { return false }
        guard let connection else { return true }
        return connection.isCurrentServer && !connection.deletionRequested && !cloud.editing
    }

    func setSyncContext(active: Bool, editing: Bool) {
        guard active != cloud.active || editing != cloud.editing else { return }
        cloud.active = active
        cloud.editing = editing
        cloud.scheduled?.cancel()
        cloud.scheduled = nil
        guard active else { return }
        if !notebook.hasStarted {
            Task { [client = cloud.client] in try? await client.verifyService() }
            return
        }
        scheduleSync(after: .milliseconds(300))
    }

    func scheduleSync(after delay: Duration) {
        guard canSync, cloud.active, !cloud.busy else { return }
        cloud.scheduled?.cancel()
        cloud.scheduled = Task { [weak self] in
            do { try await Task.sleep(for: delay) } catch { return }
            guard !Task.isCancelled, let self, self.cloud.active else { return }
            self.cloud.scheduled = nil
            await self.syncNow()
        }
    }

    private func transfer(_ operation: () async throws -> Void) async {
        guard !cloud.busy else { return }
        cloud.scheduled?.cancel()
        cloud.scheduled = nil
        cloud.busy = true
        cloud.failure = nil
        do {
            try await operation()
            cloud.attempts = 0
        } catch {
            cloud.failure = error as? FarslopeCloudError ?? .unavailable
        }
        cloud.busy = false
        if let failure = cloud.failure {
            guard let base = failure.retryDelay else { return }
            cloud.attempts = min(cloud.attempts + 1, 6)
            let seconds = min(180, base * (1 << (cloud.attempts - 1)))
            scheduleSync(after: .seconds(seconds))
        } else {
            scheduleSync(after: connection?.pending == true ? .milliseconds(650) : .seconds(120))
        }
    }

    func connect(recoveryCode: String? = nil) async {
        guard connection == nil, notebook.hasStarted || recoveryCode != nil else { return }
        await transfer {
            let initial = planBytes
            let (link, snapshot) = try await cloud.client.prepare(recoveryCode: recoveryCode)
            if let snapshot {
                do {
                    guard initial == planBytes else { throw FarslopeCloudError.conflict }
                    accept(try FarslopeVerifiedPlan(snapshot), link: link)
                } catch {
                    try? await cloud.client.forget(link)
                    throw error
                }
            } else {
                persist(link)
                try await exchange(link)
            }
        }
    }

    func syncNow() async {
        guard canSync else { return }
        guard let connection else {
            await connect()
            return
        }
        await transfer { try await exchange(connection) }
    }

    func resumeSync() async {
        guard !cloud.busy, var link = connection, link.isCurrentServer, link.deletionRequested else { return }
        link.deletionRequested = false
        persist(link)
        await syncNow()
    }

    private func exchange(_ initial: FarslopeConnection) async throws {
        var link = initial
        if link.pending {
            let sent = planBytes
            do {
                link.revision = try await cloud.client.upload(sent, to: link)
                link.pending = sent != planBytes
                link.lastSync = .now
                persist(link)
            } catch FarslopeCloudError.conflict {
                guard let snapshot = try await cloud.client.download(link) else { throw FarslopeCloudError.damaged }
                let remote = try FarslopeVerifiedPlan(snapshot)
                if remote.notebook == notebook {
                    accept(remote, link: link)
                } else {
                    cloud.conflict = remote
                }
            }
        } else {
            let snapshot = try await cloud.client.download(link, ifChanged: true)
            guard !cloud.editing, connection?.pending == false else { return }
            if let snapshot {
                accept(try FarslopeVerifiedPlan(snapshot), link: link)
            } else {
                link.lastSync = .now
                persist(link)
            }
        }
    }

    private func accept(_ remote: FarslopeVerifiedPlan, link: FarslopeConnection) {
        var updated = link
        updated.revision = remote.snapshot.revision
        updated.pending = false
        updated.lastSync = .now
        persist(updated, replacing: remote.notebook == notebook ? nil : remote)
    }

    func resolveSync(keepDevice: Bool) async {
        guard !cloud.busy, let remote = cloud.conflict, var link = connection else { return }
        cloud.conflict = nil
        link.deletionRequested = false
        if keepDevice {
            link.revision = remote.snapshot.revision
            link.pending = true
            persist(link)
        } else {
            accept(remote, link: link)
        }
        await syncNow()
    }

    func disconnect(deleteRemote: Bool) async {
        guard var link = connection else {
            guard notebook.hasStarted, !cloud.busy, !deleteRemote else { return }
            cloud.scheduled?.cancel()
            cloud.scheduled = nil
            cloud.failure = nil
            cloud.attempts = 0
            keepPlanLocal()
            return
        }
        guard !deleteRemote || link.isCurrentServer else { return }
        await transfer {
            if deleteRemote {
                link.deletionRequested = true
                persist(link)
                do {
                    if let conflict = cloud.conflict { link.revision = conflict.snapshot.revision }
                    if link.revision == nil {
                        guard let snapshot = try await cloud.client.download(link) else { throw FarslopeCloudError.damaged }
                        let remote = try FarslopeVerifiedPlan(snapshot)
                        guard remote.notebook == notebook else {
                            cloud.conflict = remote
                            return
                        }
                        link.revision = snapshot.revision
                    }
                    try await cloud.client.delete(link)
                } catch FarslopeCloudError.deleted {
                } catch FarslopeCloudError.conflict {
                    guard let snapshot = try await cloud.client.download(link) else { throw FarslopeCloudError.damaged }
                    cloud.conflict = try FarslopeVerifiedPlan(snapshot)
                    return
                }
            }
            try await cloud.client.forget(link)
            cloud.conflict = nil
            keepPlanLocal()
        }
    }
}
