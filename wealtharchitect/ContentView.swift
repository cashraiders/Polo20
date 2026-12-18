import SwiftUI

struct FarslopeRootView: View {
    @State private var workspace = FarslopeWorkspace()
    @State private var coordinator = FarslopeCoordinator()
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.scenePhase) private var phase

    var body: some View {
        @Bindable var routes = coordinator

        ZStack {
            FarslopeGround()
            switch coordinator.stage {
            case .introduction:
                FarslopeIntroView(restore: { coordinator.present(.sync) }) {
                    workspace.start()
                    coordinator.stage = .workspace
                    coordinator.present(.baseline)
                }
                .transition(.opacity)
            case .workspace:
                TabView(selection: $routes.tab) {
                    NavigationStack { FarslopeForecastView(workspace: workspace, coordinator: coordinator) }
                        .tabItem { Label("Forecast", systemImage: "chart.line.uptrend.xyaxis") }
                        .tag(FarslopeTab.forecast)
                    NavigationStack { FarslopeScenariosView(workspace: workspace, coordinator: coordinator) }
                        .tabItem { Label("Scenarios", systemImage: "arrow.triangle.branch") }
                        .tag(FarslopeTab.scenarios)
                    NavigationStack { FarslopeGoalsView(workspace: workspace, coordinator: coordinator) }
                        .tabItem { Label("Goals", systemImage: "flag") }
                        .tag(FarslopeTab.goals)
                    NavigationStack { FarslopeReportsView(workspace: workspace, coordinator: coordinator) }
                        .tabItem { Label("Reports", systemImage: "list.bullet.rectangle") }
                        .tag(FarslopeTab.reports)
                    NavigationStack { FarslopeSettingsView(workspace: workspace, coordinator: coordinator) }
                        .tabItem { Label("Settings", systemImage: "gearshape") }
                        .badge(workspace.syncNeedsAttention ? 1 : 0)
                        .tag(FarslopeTab.settings)
                }
                .transition(.opacity)
            }
        }
        .tint(FarslopeInk.mint)
        .preferredColorScheme(.dark)
        .foregroundStyle(FarslopeInk.label)
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.24), value: coordinator.stage)
        .onAppear {
            if workspace.notebook.hasStarted {
                coordinator.stage = .workspace
            }
        }
        .onChange(of: phase, initial: true) { updateSyncContext() }
        .onChange(of: coordinator.sheet?.id) { updateSyncContext() }
        .onChange(of: workspace.cloud.replacementID) {
            coordinator.tidyPaths(using: workspace)
            if coordinator.stage == .introduction && workspace.notebook.hasStarted {
                coordinator.stage = .workspace
            }
        }
        .sheet(item: $routes.sheet) { route in
            NavigationStack {
                switch route {
                case .baseline: FarslopeBaselineEditor(workspace: workspace, coordinator: coordinator)
                case .scenario(let draft): FarslopeScenarioEditor(workspace: workspace, coordinator: coordinator, scenario: draft)
                case .goal(let draft): FarslopeGoalEditor(workspace: workspace, coordinator: coordinator, goal: draft)
                case .comparison: FarslopeComparisonView(workspace: workspace, coordinator: coordinator)
                case .milestones: FarslopeMilestonesView(workspace: workspace)
                case .about: FarslopeAboutView()
                case .privacy: FarslopePrivacyView()
                case .methodology: FarslopeMethodView()
                case .sync: FarslopeCloudView(workspace: workspace)
                }
            }
            .preferredColorScheme(.dark)
            .tint(FarslopeInk.mint)
            .presentationDragIndicator(.visible)
        }
    }

    private func updateSyncContext() {
        let editing: Bool
        switch coordinator.sheet {
        case .baseline, .scenario, .goal, .comparison: editing = true
        default: editing = false
        }
        workspace.setSyncContext(active: phase == .active, editing: editing)
    }
}

struct FarslopeLaunchView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var active = false

    var body: some View {
        ZStack {
            FarslopeVista(scene: .night)
                .ignoresSafeArea()
                .opacity(0.52)
            LinearGradient(colors: [FarslopeInk.backdrop.opacity(0.3), FarslopeInk.backdrop.opacity(0.72)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 18) {
                ZStack {
                    ForEach(0..<3) { index in
                        Circle()
                            .trim(from: 0.04, to: 0.75)
                            .stroke(LinearGradient(colors: [.clear, FarslopeInk.mint.opacity(0.5)],
                                                   startPoint: .leading, endPoint: .trailing),
                                    style: StrokeStyle(lineWidth: 1.1, lineCap: .round))
                            .rotationEffect(.degrees(Double(index) * 112 + (active ? 215 : 0)))
                            .padding(CGFloat(index * 9))
                            .animation(reduceMotion ? nil : .easeInOut(duration: 1.16).delay(Double(index) * 0.04), value: active)
                    }
                    FarslopeEmblem().frame(width: 83, height: 83)
                        .mask(alignment: .leading) {
                            Rectangle().frame(width: active || reduceMotion ? 83 : 0)
                                .animation(.easeOut(duration: 0.75), value: active)
                        }
                }
                .frame(width: 144, height: 144)
                Text("Farslope")
                    .font(.largeTitle.weight(.bold))
                    .tracking(-1.3)
                    .foregroundStyle(.white)
            }
        }
        .accessibilityLabel("Farslope, loading")
        .onAppear { active = true }
    }
}

struct FarslopeIntroView: View {
    let restore: () -> Void
    let enter: () -> Void
    @State private var revealed = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .largeTitle) private var displaySize: CGFloat = 46

    var body: some View {
        GeometryReader { geo in
            let compact = geo.size.height < 760
            let height = min(geo.size.height * (compact ? 0.38 : 0.46), geo.size.width * 1.06)
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    FarslopeWordmark(large: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, geo.safeAreaInsets.top + 9)
                        .frame(minHeight: height, alignment: .topLeading)
                    VStack(alignment: .leading, spacing: 21) {
                        VStack(alignment: .leading, spacing: -2) {
                            Text("Your money,")
                                .font(.system(size: displaySize * (compact ? 0.88 : 1), weight: .bold)).tracking(-1.9)
                            Text("years from now.")
                                .font(.system(size: displaySize * (compact ? 0.85 : 0.96), weight: .medium, design: .serif).italic())
                                .tracking(-1.6)
                                .foregroundStyle(FarslopeInk.mint)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityAddTraits(.isHeader)
                        .minimumScaleFactor(0.76)
                        .padding(.bottom, 4)
                        VStack(alignment: .leading, spacing: compact ? 11 : 17) {
                            introRow("chart.line.uptrend.xyaxis", "Forecast up to 30 years", "Start with what you earn, spend and save.", FarslopeInk.mint)
                            introRow("arrow.triangle.branch", "Compare life decisions", "Try a new job, a move or a career break.", FarslopeInk.iris)
                            introRow("flag.fill", "Check your goals", "See what you could save by a chosen date.", FarslopeInk.amber)
                        }
                    }
                    .opacity(revealed || reduceMotion ? 1 : 0)
                    .offset(y: revealed || reduceMotion ? 0 : 14)
                    .animation(.easeOut(duration: 0.42), value: revealed)
                    Spacer(minLength: compact ? 16 : 30)
                    VStack(spacing: 7) {
                        Label("Your plan syncs automatically with end-to-end encryption.", systemImage: "lock.icloud")
                            .font(.footnote)
                            .foregroundStyle(FarslopeInk.muted)
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.bottom, 4)
                        Button(action: enter) {
                            HStack(spacing: 10) {
                                Text("Start my plan")
                                Image(systemName: "arrow.right")
                            }
                        }
                        .buttonStyle(FarslopePrimaryStyle())
                        Button(action: restore) {
                            Label("Restore encrypted plan", systemImage: "lock.icloud")
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(FarslopeInk.muted)
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .contentShape(Rectangle())
                        }
                    }
                    .padding(.bottom, 10)
                }
                .padding(.horizontal, 25)
                .frame(minHeight: geo.size.height + geo.safeAreaInsets.top)
                .background(alignment: .top) {
                    FarslopeVista(scene: .dawn)
                        .frame(height: height * 1.17)
                        .mask(LinearGradient(stops: [
                            .init(color: .white, location: 0.67),
                            .init(color: .white.opacity(0.28), location: 0.88),
                            .init(color: .clear, location: 1)
                        ], startPoint: .top, endPoint: .bottom))
                }
            }
            .background(FarslopeInk.backdrop)
            .scrollIndicators(.hidden)
            .ignoresSafeArea(edges: .top)
        }
        .onAppear { revealed = true }
    }

    private func introRow(_ symbol: String, _ title: String, _ detail: String, _ tint: Color) -> some View {
        HStack(spacing: 13) {
            FarslopeIconTile(symbol: symbol, tint: tint, size: 44)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline).tracking(-0.2)
                Text(detail).font(.footnote).foregroundStyle(FarslopeInk.muted)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
