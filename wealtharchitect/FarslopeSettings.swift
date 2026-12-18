import StoreKit
import SwiftUI

struct FarslopeSettingsView: View {
    let workspace: FarslopeWorkspace
    let coordinator: FarslopeCoordinator
    @Environment(\.requestReview) private var requestReview
    @State private var confirmReset = false

    private let google = URL(string: "https://www.privacypolicies.com/live/58a92eda-e5c4-4c9e-a5ae-cdeb5d53e701")

    var body: some View {
        FarslopePage {
            FarslopeHeader(title: "Settings")
            Button { coordinator.present(.milestones) } label: {
                FarslopeAchievementBanner(workspace: workspace)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("Achievements")
            .accessibilityValue("\(workspace.notebook.milestones.count) unlocked")

            VStack(alignment: .leading, spacing: 10) {
                FarslopeKicker("Your workspace")
                VStack(spacing: 0) {
                    setting("Baseline assumptions", "slider.horizontal.3") { coordinator.present(.baseline) }
                    rule
                    Button { coordinator.present(.sync) } label: {
                        FarslopeSettingLabel(title: "Encrypted sync", symbol: "lock.icloud", tint: FarslopeInk.sky,
                                             detail: workspace.syncStatus,
                                             needsAttention: workspace.syncNeedsAttention)
                    }
                    rule
                    setting("How projections work", "function", tint: FarslopeInk.iris) { coordinator.present(.methodology) }
                }
                .modifier(FarslopeCard())
            }

            VStack(alignment: .leading, spacing: 8) {
                FarslopeKicker("About and privacy")
                VStack(spacing: 0) {
                    if let google {
                        rule
                        Link(destination: google) {
                            FarslopeSettingLabel(title: "Privacy website", symbol: "globe", external: true)
                        }
                        rule
                        Link(destination: google) {
                            FarslopeSettingLabel(title: "Contact website", symbol: "envelope", external: true)
                        }
                    }
                    rule
                    setting("Rate App", "star", tint: FarslopeInk.amber, chevron: false) { requestReview() }
                }
                .modifier(FarslopeCard())
            }

            VStack(alignment: .leading, spacing: 8) {
                FarslopeKicker("Local data")
                VStack(spacing: 0) {
                    if !workspace.syncDisabled {
                        setting("Manage data and deletion", "trash", tint: FarslopeInk.coral) { coordinator.present(.sync) }
                    } else {
                        setting("Erase plan and start over", "trash", tint: FarslopeInk.coral, chevron: false) {
                            confirmReset = true
                        }
                    }
                }
                .modifier(FarslopeCard())
                if !workspace.syncDisabled {
                    Text("To erase this device’s plan, disconnect or delete the cloud copy first.")
                        .font(.footnote).foregroundStyle(FarslopeInk.muted)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .confirmationDialog("Erase this workspace?", isPresented: $confirmReset, titleVisibility: .visible) {
            Button("Erase plan", role: .destructive) {
                workspace.reset()
                coordinator.returnToIntroduction()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Your baseline, scenarios, goals and achievements will be removed from this device.")
        }
    }

    private var rule: some View {
        Divider().overlay(FarslopeInk.line).padding(.leading, 62)
    }

    private func setting(_ title: String, _ symbol: String, tint: Color = FarslopeInk.mint,
                         chevron: Bool = true, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            FarslopeSettingLabel(title: title, symbol: symbol, tint: tint, chevron: chevron)
        }
    }
}

struct FarslopeSettingLabel: View {
    let title: String
    let symbol: String
    var tint = FarslopeInk.mint
    var chevron = true
    var external = false
    var detail: String? = nil
    var needsAttention = false

    var body: some View {
        HStack(spacing: 12) {
            FarslopeIconTile(symbol: symbol, tint: tint, size: 36)
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.subheadline.weight(.medium))
                if let detail {
                    Text(detail).font(.caption)
                        .foregroundStyle(needsAttention ? FarslopeInk.amber : FarslopeInk.muted)
                }
            }
            Spacer(minLength: 6)
            if external || chevron {
                Image(systemName: external ? "arrow.up.right" : "chevron.right")
                    .font(.caption2.weight(.semibold)).foregroundStyle(FarslopeInk.muted)
            }
        }
        .foregroundStyle(FarslopeInk.label)
        .padding(.horizontal, 13)
        .padding(.vertical, 9)
        .frame(minHeight: 54)
        .contentShape(Rectangle())
    }
}

struct FarslopeReadoutBar: ViewModifier {
    let title: String
    @Environment(\.dismiss) private var dismiss

    func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }.fontWeight(.semibold)
                }
            }
    }
}

private struct FarslopeAchievementBanner: View {
    let workspace: FarslopeWorkspace
    var expanded = false

    var body: some View {
        let earned = workspace.notebook.milestones.count
        let total = FarslopeMilestone.allCases.count
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 7) {
                Image(systemName: "medal.fill").foregroundStyle(FarslopeInk.amber)
                Text("Achievements").font(.headline)
                Spacer(minLength: 0)
                if !expanded {
                    Image(systemName: "arrow.up.right")
                        .font(.subheadline.weight(.bold)).frame(width: 34, height: 34)
                        .background(FarslopeInk.backdrop.opacity(0.65), in: Circle())
                }
            }
            Text("\(earned) of \(total) unlocked")
                .font(.subheadline.weight(.medium)).foregroundStyle(FarslopeInk.label)
            HStack(spacing: 5) {
                ForEach(0..<total, id: \.self) { index in
                    Capsule().fill(index < earned ? FarslopeInk.amber : FarslopeInk.label.opacity(0.22))
                        .frame(width: 32, height: 5)
                }
            }
            .padding(.top, 1)
        }
        .padding(19)
        .frame(minHeight: expanded ? 202 : 118, alignment: .bottomLeading)
        .background {
            FarslopeVista(scene: .summit)
                .offset(x: 62)
                .mask(LinearGradient(stops: [
                    .init(color: .clear, location: 0.18), .init(color: .white.opacity(0.25), location: 0.44),
                    .init(color: .white, location: 0.81)
                ], startPoint: .leading, endPoint: .trailing))
        }
        .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
        .modifier(FarslopeCard())
    }
}

struct FarslopeMilestonesView: View {
    let workspace: FarslopeWorkspace

    var body: some View {
        FarslopePage {
            FarslopeAchievementBanner(workspace: workspace, expanded: true)
            FarslopeKicker("Milestones")
            ForEach(FarslopeMilestone.allCases) { milestone in
                let earned = workspace.notebook.milestones.contains(milestone)
                let tint = earned ? FarslopeInk.amber : FarslopeInk.muted
                HStack(spacing: 14) {
                    FarslopeIconTile(symbol: milestone.symbol, tint: tint, size: 53)
                        .padding(4)
                        .overlay {
                            Circle().stroke(tint.opacity(0.58), style: StrokeStyle(lineWidth: 1.4, dash: [1.5, 3.2]))
                        }
                    VStack(alignment: .leading, spacing: 5) {
                        Text(milestone.title).font(.headline)
                        Text(milestone.detail).font(.footnote).foregroundStyle(FarslopeInk.muted)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 0)
                    Image(systemName: earned ? "checkmark.seal.fill" : "lock")
                        .foregroundStyle(earned ? FarslopeInk.mint : FarslopeInk.muted)
                        .accessibilityLabel(earned ? "Unlocked" : "Locked")
                }
                .padding(16)
                .modifier(FarslopeCard())
                .accessibilityElement(children: .combine)
            }
        }
        .modifier(FarslopeReadoutBar(title: "Achievements"))
    }
}

struct FarslopeAboutView: View {
    var body: some View {
        FarslopePage {
            VStack(alignment: .leading, spacing: 8) {
                FarslopeWordmark(large: true)
                if let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String {
                    FarslopeKicker("Version \(version)", tint: FarslopeInk.mint)
                }
            }
            .padding(21)
            .frame(maxWidth: .infinity, minHeight: 212, alignment: .bottomLeading)
            .background {
                FarslopeVista(scene: .dawn)
                LinearGradient(colors: [.clear, FarslopeInk.backdrop.opacity(0.9)], startPoint: .center, endPoint: .bottom)
            }
            .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
            .modifier(FarslopeCard())
            FarslopeTextCard(title: "A place to plan before you decide", detail:
                "Set a baseline for your income, spending and capital. Layer dated changes over it, then check what your plan could hold when a goal comes due.")
            FarslopeTextCard(title: "Available offline", detail:
                "Forecasts, scenarios and goals work offline. Encrypted sync starts automatically. Save your recovery code in Settings to use your plan on another device.")
        }
        .modifier(FarslopeReadoutBar(title: "About"))
    }
}

struct FarslopePrivacyView: View {
    var body: some View {
        FarslopePage {
            Text("Your plan stays with you.")
                .font(.system(.largeTitle, weight: .semibold)).tracking(-1.2)
                .accessibilityAddTraits(.isHeader)
            FarslopeTextCard(title: "Local storage", detail:
                "Farslope saves your baseline, scenarios, goals, achievements and sync preferences on this device. There are no ads, analytics or tracking services.")
            FarslopeTextCard(title: "Encrypted sync", detail:
                "Farslope checks the service at launch. When you start a plan, your device automatically encrypts and syncs it with architect.wealtharchitectapp.com. The server stores the encrypted copy under a random identifier. The hosting provider processes network information such as your IP address. Your key stays in Keychain on this device. Anyone with your recovery code can access the plan.")
            FarslopeTextCard(title: "Deletion", detail:
                "In Settings → Encrypted sync, disconnect to stop syncing this plan or delete the cloud plan to replace its contents with a deletion marker. Other devices keep their local copies. Disconnecting or uninstalling leaves the cloud plan intact. To remove local data, disconnect first, then choose Erase plan and start over in Settings.")
            FarslopeTextCard(title: "CSV exports", detail:
                "Reports can save a CSV to a location you choose in the system file picker. Farslope sends the developer no report data. Manage exported copies where you chose to save them.")
            FarslopeTextCard(title: "External services", detail:
                "If you choose to open an external website or use Apple’s review prompt, that service handles the interaction under its own privacy terms. Farslope sends none of your plan data with those actions.")
        }
        .modifier(FarslopeReadoutBar(title: "Privacy policy"))
    }
}

struct FarslopeMethodView: View {
    var body: some View {
        FarslopePage {
            FarslopeTextCard(title: "Every month", detail:
                "The starting positive balance earns the monthly equivalent of your annual return. Take-home income is added and spending is deducted. Base spending starts at your entered amount and compounds monthly using your annual cost growth.")
            FarslopeTextCard(title: "Dated events", detail:
                "Recurring changes begin in the chosen month and last for the duration you enter, or through the horizon when duration is zero. Changes that overlap are added. Combined income and spending each have a floor of zero. One-time costs apply in the event’s start month.")
            FarslopeTextCard(title: "Reading the outcome", detail:
                "A goal compares the projected month-end balance with a target. Each goal uses the full balance independently. A negative balance shows a funding shortfall. The projection uses your entered assumptions and omits borrowing interest, taxes on growth and exchange rates.")
        }
        .modifier(FarslopeReadoutBar(title: "Projection method"))
    }
}

struct FarslopeTextCard: View {
    let title: String
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline).accessibilityAddTraits(.isHeader)
            Text(detail).font(.subheadline).lineSpacing(3).foregroundStyle(FarslopeInk.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .modifier(FarslopeCard())
    }
}
