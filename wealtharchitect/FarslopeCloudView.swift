import SwiftUI
import UIKit

struct FarslopeCloudView: View {
    private enum Confirmation: String, Identifiable {
        case restore = "Replace local plan"
        case disconnect = "Disconnect"
        case delete = "Delete cloud copy"
        case keepDevice = "Replace cloud copy"
        case keepCloud = "Replace this device’s copy"

        var id: String { rawValue }
        var detail: String {
            switch self {
            case .restore: "This will replace your local workspace with the plan from the recovery code. Local changes will be lost."
            case .disconnect: "Automatic sync will stop for this plan. Your local copy stays on this device. If a cloud copy exists, save its code first so you can access it later."
            case .delete: "Automatic sync will stop. The encrypted cloud copy will be deleted and the code will stop working on all devices. Your local plan stays on this device."
            case .keepDevice: "Replace the cloud plan with the version saved on this device. Changes made on other devices may be lost."
            case .keepCloud: "Replace your entire local plan with the cloud version. Unsynced changes on this device will be lost."
            }
        }
    }

    let workspace: FarslopeWorkspace
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var phase
    @State private var restoring = false
    @State private var input = ""
    @State private var revealed: String?
    @State private var copied = false
    @State private var confirmation: Confirmation?
    @State private var notice: String?
    @FocusState private var focused: Bool

    private var cloud: FarslopeSync { workspace.cloud }
    private var needsSetup: Bool { !workspace.notebook.hasStarted || workspace.syncDisabled }
    private var restoreMode: Bool { restoring || !workspace.notebook.hasStarted }

    var body: some View {
        FarslopePage {
            if needsSetup {
                setup
            } else {
                syncDetails(workspace.connection)
            }
            if let failure = cloud.failure, needsSetup {
                Label(failure.localizedDescription, systemImage: "exclamationmark.triangle")
                    .font(.subheadline).foregroundStyle(FarslopeInk.amber)
                    .accessibilityAddTraits(.isStaticText)
            } else if let notice {
                Label(notice, systemImage: "checkmark.circle")
                    .font(.subheadline).foregroundStyle(FarslopeInk.mint)
            }
        }
        .navigationTitle("Encrypted sync")
        .navigationBarTitleDisplayMode(.inline)
        .scrollDismissesKeyboard(.interactively)
        .interactiveDismissDisabled(cloud.busy && needsSetup)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Done") { dismiss() }.disabled(cloud.busy && needsSetup)
            }
        }
        .onChange(of: phase) { _, value in
            if value != .active { revealed = nil; copied = false }
        }
        .confirmationDialog("Confirm your choice", isPresented: Binding(
            get: { confirmation != nil },
            set: { if !$0 { confirmation = nil } }
        ), presenting: confirmation) { action in
            Button(action.rawValue, role: .destructive) { perform(action) }
            Button("Cancel", role: .cancel) {}
        } message: { action in
            Text(action.detail)
        }
    }

    private var setup: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 10) {
                FarslopeIconTile(symbol: "lock.icloud.fill", tint: FarslopeInk.sky, size: 46)
                Text("One plan across devices")
                    .font(.title2.weight(.bold)).tracking(-0.65)
                Text("Your device encrypts your plan before syncing. Forecasts still work offline.")
                    .font(.subheadline).foregroundStyle(FarslopeInk.muted).lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                FarslopeVista(scene: .night)
                    .offset(x: 70, y: -16)
                    .mask(LinearGradient(colors: [.clear, .white], startPoint: .leading, endPoint: .trailing))
                    .mask(LinearGradient(colors: [.white, .clear], startPoint: .top, endPoint: .bottom))
            }
            .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
            .modifier(FarslopeCard())
            if workspace.notebook.hasStarted {
                Picker("Sync mode", selection: $restoring) {
                    Text("New cloud plan").tag(false)
                    Text("Restore with code").tag(true)
                }
                .pickerStyle(.segmented)
                .onChange(of: restoring) { _, _ in
                    notice = nil
                    cloud.failure = nil
                    input = ""
                }
            }

            if restoreMode {
                FarslopeEditorSection(title: "Recovery code", symbol: "key", tint: FarslopeInk.sky) {
                    SecureField("FS1-…", text: $input)
                        .textInputAutocapitalization(.never).autocorrectionDisabled()
                        .accessibilityIdentifier("sync.code")
                        .focused($focused)
                        .modifier(FarslopeFieldFrame())
                    Text("On your other device, open Settings → Encrypted sync → Show recovery code.")
                        .font(.footnote).foregroundStyle(FarslopeInk.muted)
                }
            } else {
                Text("A new encrypted copy will sync automatically. Save its new recovery code to use this plan on another device.")
                    .font(.footnote).foregroundStyle(FarslopeInk.muted)
            }
            Button {
                focused = false
                notice = nil
                if restoreMode && workspace.notebook.hasStarted {
                    confirmation = .restore
                } else {
                    startConnection()
                }
            } label: {
                if cloud.busy {
                    ProgressView().tint(FarslopeInk.backdrop)
                } else {
                    Label(restoreMode ? "Restore plan" : "Create cloud plan",
                          systemImage: restoreMode ? "icloud.and.arrow.down" : "icloud.and.arrow.up")
                }
            }
            .buttonStyle(FarslopePrimaryStyle())
            .disabled(restoreMode && input.isEmpty)
            .opacity(restoreMode && input.isEmpty ? 0.5 : 1)
        }
        .disabled(cloud.busy)
    }

    @ViewBuilder private func syncDetails(_ link: FarslopeConnection?) -> some View {
        let previousServer = link?.isCurrentServer == false
        let deleting = link?.deletionRequested == true
        FarslopeEditorSection(title: "Connection", symbol: "network", tint: FarslopeInk.sky) {
            HStack(spacing: 12) {
                FarslopeIconTile(symbol: "lock.icloud", tint: FarslopeInk.mint)
                VStack(alignment: .leading, spacing: 4) {
                    Text(workspace.syncStatus).font(.headline)
                    Text(previousServer ? "Sync stopped" : "End-to-end encryption")
                        .font(.footnote).foregroundStyle(FarslopeInk.muted)
                }
                Spacer()
                if cloud.busy { ProgressView() }
            }
            if let last = link?.lastSync {
                Text("Last sync \(last.formatted(date: .abbreviated, time: .standard))")
                    .font(.caption).foregroundStyle(FarslopeInk.muted)
            }
            if previousServer {
                Text(FarslopeCloudError.previousServer.localizedDescription)
                    .font(.footnote).foregroundStyle(FarslopeInk.amber)
            } else if deleting {
                Text("Automatic sync is paused. Retry Delete cloud plan, or resume sync to keep the cloud copy if it still exists.")
                    .font(.footnote).foregroundStyle(FarslopeInk.amber)
            } else if link?.pending != false {
                Text("Changes are saved locally until sync succeeds.").font(.footnote).foregroundStyle(FarslopeInk.amber)
            }
            if let failure = cloud.failure {
                Text(failure.localizedDescription).font(.footnote).foregroundStyle(FarslopeInk.amber)
            }
            if !previousServer && cloud.conflict == nil {
                Button {
                    Task {
                        if deleting { await workspace.resumeSync() }
                        else { await workspace.syncNow() }
                    }
                } label: {
                    Label(deleting ? "Resume sync" : "Sync now", systemImage: "arrow.triangle.2.circlepath")
                }
                .buttonStyle(FarslopePrimaryStyle(filled: false))
                .disabled(cloud.busy)
            }
        }

        if let remote = cloud.conflict {
            FarslopeEditorSection(title: "Both copies changed", symbol: "exclamationmark.triangle", tint: FarslopeInk.amber) {
                Text("Sync is paused. Choose one complete plan to keep on your devices.")
                    .font(.subheadline).foregroundStyle(FarslopeInk.amber)
                summary("This device", workspace.notebook)
                summary("Cloud", remote.notebook)
                Button("Keep this device’s plan") { confirmation = .keepDevice }
                    .buttonStyle(FarslopePrimaryStyle(filled: false))
                Button("Use the cloud plan") { confirmation = .keepCloud }
                    .buttonStyle(FarslopePrimaryStyle(filled: false))
            }
        }

        if let link { recoverySection(link) }

        VStack(spacing: 0) {
            Button { confirmation = .disconnect } label: {
                FarslopeSettingLabel(title: "Disconnect this device", symbol: "icloud.slash", chevron: false)
            }
            if link?.isCurrentServer == true {
                Divider().overlay(FarslopeInk.line)
                Button { confirmation = .delete } label: {
                    FarslopeSettingLabel(title: "Delete cloud plan", symbol: "trash", tint: FarslopeInk.coral, chevron: false)
                }
            }
        }
        .modifier(FarslopeCard())
        .disabled(cloud.busy)
    }

    private func recoverySection(_ link: FarslopeConnection) -> some View {
        FarslopeEditorSection(title: "Recovery code", symbol: "key", tint: FarslopeInk.amber) {
            Text("Save this code in a password manager. Anyone with the code can read, change or delete the plan. A lost code cannot be reset.")
                .font(.footnote).foregroundStyle(FarslopeInk.muted)
            if let revealed {
                Text(verbatim: revealed).font(.callout.monospaced())
                    .privacySensitive().fixedSize(horizontal: false, vertical: true)
                HStack {
                    Button(copied ? "Copied for 2 minutes" : "Copy code") {
                        UIPasteboard.general.setItems([["public.utf8-plain-text": revealed]],
                            options: [.localOnly: true, .expirationDate: Date().addingTimeInterval(120)])
                        copied = true
                    }
                    Spacer()
                    Button("Hide") { self.revealed = nil; copied = false }
                }
                .frame(minHeight: 44)
            } else {
                Button("Show recovery code") {
                    Task {
                        do {
                            let code = try await cloud.client.recoveryCode(link)
                            guard phase == .active, workspace.connection?.keyID == link.keyID else { return }
                            revealed = code
                        } catch { cloud.failure = .keychain }
                    }
                }
                .frame(minHeight: 44)
            }
        }

    }

    private func summary(_ name: String, _ plan: FarslopeNotebook) -> some View {
        DisclosureGroup(name) {
            LazyVStack(alignment: .leading, spacing: 7) {
                let base = plan.baseline
                Text("\(FarslopeCalendar.label(0, from: plan.anchor)) · \(base.currency.rawValue)")
                    .fontWeight(.semibold).foregroundStyle(FarslopeInk.label)
                if plan.hasBaseline {
                    Text("Capital \(base.currency.amount(base.openingCapital))")
                    Text("Monthly income \(base.currency.amount(base.monthlyIncome))")
                    Text("Monthly costs \(base.currency.amount(base.monthlySpending))")
                    Text("\(base.years) years · Return \(base.annualReturn.formatted())% · Cost growth \(base.annualCostGrowth.formatted())%")
                } else { Text("No baseline") }
                ForEach(plan.scenarios) { item in
                    DisclosureGroup(item.title) {
                        LazyVStack(alignment: .leading, spacing: 12) {
                            ForEach(item.changes) { event in
                                eventDetails(event, in: plan)
                            }
                        }
                    }
                }
                ForEach(plan.goals) { item in
                    Text("\(item.title) · \(item.kind.rawValue) · \(base.currency.amount(item.amount)) · Month \(item.month)")
                }
                ForEach(FarslopeMilestone.allCases.filter { plan.milestones.contains($0) }) { milestone in
                    Label(milestone.title, systemImage: "checkmark.seal")
                }
            }
            .font(.footnote).foregroundStyle(FarslopeInk.muted)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func eventDetails(_ event: FarslopeChange, in plan: FarslopeNotebook) -> some View {
        let money = plan.baseline.currency
        let start = FarslopeCalendar.label(event.month, from: plan.anchor)
        let duration = event.duration == 0 ? "Through forecast" : "\(event.duration) months"
        return VStack(alignment: .leading, spacing: 4) {
            Text(event.kind.rawValue).fontWeight(.medium).foregroundStyle(FarslopeInk.label)
            Text("\(start) · \(duration)")
            Text("Monthly income change \(money.amount(event.incomeDelta))")
            Text("Monthly spending change \(money.amount(event.spendingDelta))")
            Text("One-time cost \(money.amount(event.upfrontCost))")
        }
    }

    private func startConnection() {
        Task {
            let fromIntro = !workspace.notebook.hasStarted
            await workspace.connect(recoveryCode: restoreMode ? input : nil)
            if workspace.connection != nil {
                input = ""
                restoring = false
                if fromIntro { dismiss() }
            }
        }
    }

    private func perform(_ action: Confirmation) {
        switch action {
        case .restore: startConnection()
        case .keepCloud, .keepDevice:
            Task { await workspace.resolveSync(keepDevice: action == .keepDevice) }
        case .disconnect, .delete:
            Task {
                await workspace.disconnect(deleteRemote: action == .delete)
                if workspace.connection == nil {
                    revealed = nil
                    copied = false
                    notice = action == .delete ? "Cloud copy deleted. Your local plan is safe." : "Disconnected. Your local plan is safe."
                }
            }
        }
    }
}
