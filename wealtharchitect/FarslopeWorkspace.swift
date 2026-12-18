import Foundation
import Observation

@MainActor @Observable
final class FarslopeWorkspace {
    private(set) var notebook: FarslopeNotebook
    private(set) var connection: FarslopeConnection?
    private(set) var syncDisabled = false
    @ObservationIgnored private(set) var planBytes: Data
    let cloud: FarslopeSync
    private let defaults: UserDefaults
    private let storageKey = "farslope.notebook.v1"
    @ObservationIgnored private let projections: NSCache<NSString, FarslopeProjectionSnapshot> = {
        let cache = NSCache<NSString, FarslopeProjectionSnapshot>()
        cache.countLimit = 24
        return cache
    }()
    @ObservationIgnored private var sortedGoals: [FarslopeGoal]?
    @ObservationIgnored private var monthLabels: [Int: String] = [:]

    init(defaults: UserDefaults = .standard, client: FarslopeCloudClient = FarslopeCloudClient()) {
        self.defaults = defaults
        cloud = FarslopeSync(client: client)
        let record = defaults.dictionary(forKey: storageKey)
        let data = record?["plan"] as? Data ?? defaults.data(forKey: storageKey)
        let decoded = data.flatMap { try? JSONDecoder().decode(FarslopeNotebook.self, from: $0) }
        let migrated = decoded == nil ? data.flatMap { FarslopeV1Migration.restore($0) } : nil
        let plan = decoded ?? migrated ?? FarslopeNotebook()
        notebook = plan
        planBytes = (decoded != nil ? data : nil) ?? (try? JSONEncoder().encode(plan)) ?? Data()
        if decoded != nil, let record {
            if let metadata = record["connection"] as? Data {
                connection = try? JSONDecoder().decode(FarslopeConnection.self, from: metadata)
            }
            syncDisabled = connection == nil && (record["syncDisabled"] as? Bool == true || record["connection"] != nil)
        } else if migrated != nil {
            defaults.set(planBytes, forKey: storageKey)
        }
    }

    var hasBaseline: Bool { notebook.hasBaseline }
    var baseline: FarslopeBaseline { notebook.baseline }
    var scenarios: [FarslopeScenario] { notebook.scenarios }
    var goals: [FarslopeGoal] {
        let records = notebook.goals
        if let sortedGoals { return sortedGoals }
        let sorted = records.sorted { $0.month > $1.month }
        sortedGoals = sorted
        return sorted
    }
    var currency: FarslopeCurrency { baseline.currency }

    func start() {
        cloud.failure = nil
        var next = notebook
        next.hasStarted = true
        commit(next)
    }

    func saveBaseline(_ baseline: FarslopeBaseline) {
        var next = notebook
        if !next.hasBaseline && next.goals.isEmpty && next.scenarios.isEmpty {
            next.anchor = FarslopeCalendar.start()
        }
        if next.baseline != baseline { projections.removeAllObjects() }
        next.baseline = baseline
        next.hasBaseline = true
        next.milestones.insert(.baseline)
        commit(next)
    }

    func saveScenario(_ scenario: FarslopeScenario) {
        var next = notebook
        if let index = next.scenarios.firstIndex(where: { $0.id == scenario.id }) {
            if next.scenarios[index].changes != scenario.changes {
                projections.removeObject(forKey: scenario.id.uuidString as NSString)
            }
            next.scenarios[index] = scenario
        } else {
            next.scenarios.append(scenario)
        }
        next.milestones.insert(.firstChange)
        commit(next)
    }

    func removeScenario(_ scenario: FarslopeScenario) {
        var next = notebook
        next.scenarios.removeAll { $0.id == scenario.id }
        projections.removeObject(forKey: scenario.id.uuidString as NSString)
        commit(next)
    }

    func saveGoal(_ goal: FarslopeGoal) {
        var next = notebook
        if let index = next.goals.firstIndex(where: { $0.id == goal.id }) {
            next.goals[index] = goal
        } else {
            next.goals.append(goal)
        }
        next.milestones.insert(.checkpoint)
        commit(next)
    }

    func removeGoal(_ goal: FarslopeGoal) {
        var next = notebook
        next.goals.removeAll { $0.id == goal.id }
        commit(next)
    }

    func recordComparison() {
        guard !notebook.milestones.contains(.comparison) else { return }
        var next = notebook
        next.milestones.insert(.comparison)
        commit(next)
    }

    func reset() {
        guard connection == nil, !cloud.busy else { return }
        cloud.scheduled?.cancel()
        cloud.scheduled = nil
        cloud.attempts = 0
        syncDisabled = false
        defaults.removeObject(forKey: storageKey)
        projections.removeAllObjects()
        sortedGoals = nil
        monthLabels.removeAll()
        notebook = FarslopeNotebook()
        planBytes = Data()
        cloud.failure = nil
    }

    func loadSampleData() {
        guard !cloud.busy else { return }
        projections.removeAllObjects()
        sortedGoals = nil
        monthLabels.removeAll()
        cloud.failure = nil
        let sample = FarslopeSampleData.notebook()
        guard let data = try? JSONEncoder().encode(sample) else { return }
        notebook = sample
        planBytes = data
        var link = connection
        link?.pending = true
        persist(link)
        if connection != nil, !syncDisabled {
            scheduleSync(after: .milliseconds(650))
        }
    }

    func label(_ month: Int) -> String {
        let anchor = notebook.anchor
        if let label = monthLabels[month] { return label }
        let label = FarslopeCalendar.label(month, from: anchor)
        monthLabels[month] = label
        return label
    }

    func title(for path: FarslopePath) -> String {
        scenario(for: path)?.title ?? "Baseline"
    }

    func trace(for path: FarslopePath = .baseline) -> [FarslopeBalanceMark] {
        series(for: path).marks
    }

    func series(for path: FarslopePath) -> FarslopeBalanceSeries {
        snapshot(for: path).series
    }

    func report(for path: FarslopePath) -> FarslopeAnnualReport {
        snapshot(for: path).report
    }

    private func snapshot(for path: FarslopePath) -> FarslopeProjectionSnapshot {
        let inputs = baseline
        let scenario = scenario(for: path)
        let key = (scenario?.id.uuidString ?? "baseline") as NSString
        if let cached = projections.object(forKey: key) { return cached }
        let snapshot = FarslopeProjectionSnapshot(inputs, changes: scenario?.changes ?? [])
        projections.setObject(snapshot, forKey: key)
        return snapshot
    }

    func contains(_ path: FarslopePath) -> Bool {
        path == .baseline || scenario(for: path) != nil
    }

    private func scenario(for path: FarslopePath) -> FarslopeScenario? {
        guard case let .scenario(id) = path else { return nil }
        return scenarios.first { $0.id == id }
    }

    private func commit(_ value: FarslopeNotebook) {
        guard notebook != value, let data = try? JSONEncoder().encode(value) else { return }
        if notebook.goals != value.goals { sortedGoals = nil }
        if notebook.anchor != value.anchor { monthLabels.removeAll() }
        notebook = value
        planBytes = data
        var link = connection
        link?.pending = true
        persist(link)
        scheduleSync(after: .milliseconds(650))
    }

    func keepPlanLocal() {
        syncDisabled = true
        persist(nil)
    }

    func persist(_ link: FarslopeConnection?, replacing remote: FarslopeVerifiedPlan? = nil) {
        if let remote {
            projections.removeAllObjects()
            sortedGoals = nil
            monthLabels.removeAll()
            notebook = remote.notebook
            planBytes = remote.snapshot.data
            cloud.replacementID = UUID()
        }
        if let link, let metadata = try? JSONEncoder().encode(link) {
            syncDisabled = false
            defaults.set(["plan": planBytes, "connection": metadata], forKey: storageKey)
        } else if syncDisabled {
            defaults.set(["plan": planBytes, "syncDisabled": true], forKey: storageKey)
        } else {
            defaults.set(planBytes, forKey: storageKey)
        }
        connection = link
    }
}

enum FarslopeTab: Hashable {
    case forecast, scenarios, goals, reports, settings
}

enum FarslopeSheet: Identifiable {
    case baseline
    case scenario(FarslopeScenario?)
    case goal(FarslopeGoal?)
    case comparison
    case milestones
    case about
    case privacy
    case methodology
    case sync

    var id: String {
        switch self {
        case .baseline: "baseline"
        case .scenario(let value): "scenario-\(value?.id.uuidString ?? "new")"
        case .goal(let value): "goal-\(value?.id.uuidString ?? "new")"
        case .comparison: "comparison"
        case .milestones: "milestones"
        case .about: "about"
        case .privacy: "privacy"
        case .methodology: "methodology"
        case .sync: "sync"
        }
    }
}

@Observable
final class FarslopeCoordinator {
    enum Stage { case introduction, workspace }

    var stage = Stage.introduction
    var tab = FarslopeTab.forecast
    var sheet: FarslopeSheet?
    var forecastPath = FarslopePath.baseline
    var goalPath = FarslopePath.baseline
    var reportPath = FarslopePath.baseline
    var comparisonLeft = FarslopePath.baseline
    var comparisonRight = FarslopePath.baseline

    func open(_ tab: FarslopeTab) { self.tab = tab }
    func present(_ sheet: FarslopeSheet) { self.sheet = sheet }
    func dismissSheet() { sheet = nil }

    func compare(with scenario: FarslopeScenario) {
        comparisonLeft = .baseline
        comparisonRight = .scenario(scenario.id)
        present(.comparison)
    }

    func openComparison(using workspace: FarslopeWorkspace) {
        guard let first = workspace.scenarios.first else { return }
        if !workspace.contains(comparisonLeft) || !workspace.contains(comparisonRight) || comparisonLeft == comparisonRight {
            comparisonLeft = .baseline
            comparisonRight = .scenario(first.id)
        }
        present(.comparison)
    }

    func tidyPaths(using workspace: FarslopeWorkspace) {
        if !workspace.contains(forecastPath) { forecastPath = .baseline }
        if !workspace.contains(goalPath) { goalPath = .baseline }
        if !workspace.contains(reportPath) { reportPath = .baseline }
        if !workspace.contains(comparisonLeft) { comparisonLeft = .baseline }
        if !workspace.contains(comparisonRight) { comparisonRight = .baseline }
    }

    func returnToIntroduction() {
        tab = .forecast
        forecastPath = .baseline
        goalPath = .baseline
        reportPath = .baseline
        comparisonLeft = .baseline
        comparisonRight = .baseline
        sheet = nil
        stage = .introduction
    }
}
