import SwiftUI

struct FarslopeScenariosView: View {
    let workspace: FarslopeWorkspace
    let coordinator: FarslopeCoordinator

    var body: some View {
        FarslopePage {
            FarslopeHeader(
                title: "Scenarios",
                scene: workspace.scenarios.isEmpty ? nil : .fork,
                action: { coordinator.present(.scenario(nil)) },
                actionLabel: "New scenario"
            )

            if workspace.scenarios.isEmpty {
                FarslopeEmpty(
                    symbol: "arrow.triangle.branch",
                    title: "What if life changes?",
                    detail: "Try a new job, a move or a year off. Choose when it starts and how it affects your budget.",
                    actionTitle: "Build a scenario", scene: .fork
                ) { coordinator.present(.scenario(nil)) }
            } else {
                let baseline = workspace.hasBaseline ? workspace.series(for: .baseline) : nil
                if let baseline, let end = baseline.marks.last {
                    comparisonButton(end)
                } else {
                    FarslopeEmpty(
                        symbol: "scope", title: "Set your starting point",
                        detail: "Add a baseline to estimate the effect of your saved scenarios.",
                        actionTitle: "Set up baseline"
                    ) { coordinator.present(.baseline) }
                }

                HStack {
                    FarslopeKicker("Saved scenarios")
                        .accessibilityAddTraits(.isHeader)
                    Spacer(minLength: 8)
                    if baseline != nil {
                        HStack(spacing: 5) {
                            Path { path in
                                path.move(to: .zero)
                                path.addLine(to: CGPoint(x: 19, y: 0))
                            }
                            .stroke(style: StrokeStyle(lineWidth: 1.25, dash: [4, 3]))
                            .frame(width: 19, height: 1)
                            .accessibilityHidden(true)
                            Text("Baseline").font(.caption)
                        }
                        .foregroundStyle(FarslopeInk.muted)
                        .accessibilityLabel("Dashed line shows baseline")
                    }
                }
                ForEach(workspace.scenarios) { scenario in
                    scenarioCard(scenario, baseline: baseline)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func comparisonButton(_ end: FarslopeBalanceMark) -> some View {
        Button {
            coordinator.openComparison(using: workspace)
        } label: {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 12) {
                    baselineReadout(end).fixedSize(horizontal: true, vertical: false)
                    Spacer(minLength: 0)
                    compareLabel.fixedSize()
                }
                VStack(alignment: .leading, spacing: 12) {
                    baselineReadout(end)
                    compareLabel
                }
            }
            .padding(17)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .modifier(FarslopeCard(color: FarslopeInk.tide.opacity(0.42), border: FarslopeInk.tide))
        }
        .accessibilityIdentifier("scenarios.compare")
    }

    private func baselineReadout(_ end: FarslopeBalanceMark) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Baseline · \(workspace.label(end.month))")
                .font(.caption.weight(.medium)).foregroundStyle(FarslopeInk.muted)
            Text(workspace.currency.amount(end.capital, compact: true))
                .font(.system(.title, design: .rounded, weight: .semibold))
                .tracking(-0.9).monospacedDigit()
                .accessibilityLabel(workspace.currency.amount(end.capital))
        }
    }

    private var compareLabel: some View {
        Label("Compare paths", systemImage: "arrow.left.arrow.right")
            .font(.footnote.weight(.semibold))
            .foregroundStyle(FarslopeInk.backdrop)
            .padding(.horizontal, 14)
            .frame(minHeight: 44)
            .background(FarslopeInk.mint, in: Capsule())
    }

    private func scenarioCard(_ scenario: FarslopeScenario, baseline: FarslopeBalanceSeries?) -> some View {
        let series = baseline.map { _ in workspace.series(for: .scenario(scenario.id)) }
        let count = scenario.changes.count
        let first = scenario.changes.min { $0.month < $1.month }

        return VStack(spacing: 0) {
            Button {
                coordinator.present(.scenario(scenario))
            } label: {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(spacing: 12) {
                        FarslopeIconTile(symbol: first?.kind.symbol ?? "slider.horizontal.3", tint: FarslopeInk.iris, size: 42)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(scenario.title).font(.headline).fixedSize(horizontal: false, vertical: true)
                            if let first {
                                Text("\(count) \(count == 1 ? "event" : "events") · From \(workspace.label(first.month))")
                                    .font(.caption).foregroundStyle(FarslopeInk.muted)
                            }
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "pencil")
                            .font(.body.weight(.medium)).foregroundStyle(FarslopeInk.muted)
                            .accessibilityHidden(true)
                    }
                    if let series, let baseline, let end = series.marks.last, let reference = baseline.marks.last {
                        let delta = end.capital - reference.capital
                        let tint = delta < 0 ? FarslopeInk.coral : delta > 0 ? FarslopeInk.mint : FarslopeInk.iris
                        HStack(spacing: 14) {
                            VStack(alignment: .leading, spacing: 3) {
                                let amount = workspace.currency.amount(delta, compact: true)
                                Text(delta > 0 ? "+\(amount)" : amount)
                                    .font(.system(.title2, design: .rounded, weight: .semibold))
                                    .monospacedDigit().tracking(-0.55)
                                    .foregroundStyle(tint)
                                    .lineLimit(1).minimumScaleFactor(0.65)
                                    .accessibilityLabel(workspace.currency.amount(delta))
                                Text("vs baseline").font(.caption).foregroundStyle(FarslopeInk.muted)
                            }
                            .layoutPriority(1)
                            Spacer(minLength: 0)
                            FarslopePathPreview(baseline: baseline, scenario: series, tint: tint)
                                .equatable()
                                .frame(minWidth: 68, maxWidth: 142, minHeight: 52, maxHeight: 52)
                        }
                    }
                }
                .padding(17)
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .accessibilityHint("Edit scenario")

            if let end = series?.marks.last {
                Divider().overlay(FarslopeInk.line).padding(.horizontal, 17)
                Button {
                    coordinator.compare(with: scenario)
                } label: {
                    HStack(spacing: 12) {
                        Text("\(workspace.currency.amount(end.capital, compact: true)) projected")
                            .font(.subheadline.monospacedDigit()).foregroundStyle(FarslopeInk.muted)
                        Spacer(minLength: 0)
                        HStack(spacing: 5) {
                            Text("Compare").font(.subheadline.weight(.semibold))
                            Image(systemName: "arrow.up.right").font(.caption.weight(.bold))
                        }
                        .foregroundStyle(FarslopeInk.mint)
                    }
                    .padding(.horizontal, 17)
                    .padding(.vertical, 9)
                    .frame(minHeight: 48)
                    .contentShape(Rectangle())
                }
                .accessibilityLabel("Compare \(scenario.title) with baseline")
                .accessibilityValue("\(workspace.currency.amount(end.capital)) projected")
            }
        }
        .modifier(FarslopeCard())
    }
}

private struct FarslopePathPreview: View, Equatable {
    let baseline: FarslopeBalanceSeries
    let scenario: FarslopeBalanceSeries
    let tint: Color

    var body: some View {
        Canvas(rendersAsynchronously: true) { context, size in
            let low = min(baseline.limits.lowerBound, scenario.limits.lowerBound)
            let high = max(baseline.limits.upperBound, scenario.limits.upperBound)
            let step = (size.width - 12) / CGFloat(max(scenario.lastMonth, 1))
            func point(_ mark: FarslopeBalanceMark) -> CGPoint {
                let fraction = high == low ? 0.5 : (mark.capital - low) / (high - low)
                return CGPoint(x: 4 + CGFloat(mark.month) * step, y: 7 + (1 - fraction) * (size.height - 14))
            }

            let points = scenario.marks.map(point)
            guard let start = points.first, let end = points.last else { return }
            let curve = Path { $0.addLines(points) }
            var underlay = curve
            underlay.addLine(to: CGPoint(x: end.x, y: size.height))
            underlay.addLine(to: CGPoint(x: start.x, y: size.height))
            underlay.closeSubpath()
            context.fill(underlay, with: .linearGradient(
                Gradient(colors: [tint.opacity(0.34), tint.opacity(0.01)]),
                startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)
            ))
            context.stroke(Path { $0.addLines(baseline.marks.map(point)) }, with: .color(FarslopeInk.muted),
                           style: StrokeStyle(lineWidth: 1.25, dash: [4, 3]))
            context.stroke(curve, with: .color(tint),
                           style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
            let marker = CGRect(x: end.x - 3, y: end.y - 3, width: 6, height: 6)
            context.fill(Path(ellipseIn: marker.insetBy(dx: -4, dy: -4)), with: .color(tint.opacity(0.2)))
            context.fill(Path(ellipseIn: marker), with: .color(tint))
        }
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }
}

struct FarslopeGoalsView: View {
    let workspace: FarslopeWorkspace
    @Bindable var coordinator: FarslopeCoordinator
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let goals = workspace.goals
        let marks = workspace.hasBaseline && !goals.isEmpty ? workspace.trace(for: coordinator.goalPath) : []

        FarslopePage {
            FarslopeHeader(
                title: "Goal timeline",
                subtitle: workspace.hasBaseline && !goals.isEmpty ? "Each target is checked independently." : nil,
                scene: goals.isEmpty ? nil : .summit,
                action: { coordinator.present(.goal(nil)) },
                actionLabel: "New goal"
            )

            if goals.isEmpty {
                FarslopeEmpty(
                    symbol: "flag",
                    title: "Put a date on it",
                    detail: "Set a target for a home, a safety buffer or time off. See how much your plan could hold by then.",
                    actionTitle: "Set a goal", scene: .summit
                ) { coordinator.present(.goal(nil)) }
            } else {
                if workspace.hasBaseline {
                    coverageSummary(goals, marks: marks)
                } else {
                    FarslopeEmpty(
                        symbol: "scope", title: "Check your goal coverage",
                        detail: "Add a baseline to see projected capital at each goal date.",
                        actionTitle: "Set up baseline"
                    ) { coordinator.present(.baseline) }
                }

                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(goals) { goal in
                        goalRow(goal, capital: marks.indices.contains(goal.month) ? marks[goal.month].capital : nil,
                                isLast: goal.id == goals.last?.id)
                    }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func coverageSummary(_ goals: [FarslopeGoal], marks: [FarslopeBalanceMark]) -> some View {
        let counts = goals.reduce(into: (covered: 0, short: 0, beyond: 0)) { totals, goal in
            if !marks.indices.contains(goal.month) { totals.beyond += 1 }
            else if marks[goal.month].capital >= goal.amount { totals.covered += 1 }
            else { totals.short += 1 }
        }
        let layout = typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(spacing: 16)) : AnyLayout(HStackLayout(spacing: 21))
        return VStack(spacing: 15) {
            layout {
                FarslopeCoverageDial(covered: counts.covered, short: counts.short, total: goals.count)
                VStack(spacing: 13) {
                    status("Covered", count: counts.covered, tint: FarslopeInk.mint)
                    status("Shortfall", count: counts.short, tint: FarslopeInk.amber)
                    status("Beyond horizon", count: counts.beyond, tint: FarslopeInk.iris)
                }
            }
            if !workspace.scenarios.isEmpty {
                FarslopePathPicker(label: "Goal projection path", selection: $coordinator.goalPath, workspace: workspace)
            }
        }
        .padding(17)
        .modifier(FarslopeCard())
    }

    private func status(_ label: String, count: Int, tint: Color) -> some View {
        HStack(spacing: 9) {
            Circle().fill(tint).frame(width: 8, height: 8)
            Text(label).font(.subheadline).foregroundStyle(FarslopeInk.muted)
            Spacer(minLength: 0)
            Text(count.formatted())
                .font(.system(.body, design: .rounded, weight: .semibold)).monospacedDigit()
                .contentTransition(.numericText())
        }
        .accessibilityElement(children: .combine)
    }

    private func goalRow(_ goal: FarslopeGoal, capital: Double?, isLast: Bool) -> some View {
        let tint = capital.map { $0 >= goal.amount ? FarslopeInk.mint : FarslopeInk.amber } ?? FarslopeInk.iris
        return VStack(alignment: .leading, spacing: 9) {
            FarslopeKicker(workspace.label(goal.month), tint: tint)
            Button {
                coordinator.present(.goal(goal))
            } label: {
                goalCard(goal, capital: capital, tint: tint)
                    .contentShape(Rectangle())
            }
            .accessibilityHint("Edit goal")
        }
        .padding(.bottom, isLast ? 0 : 20)
        .padding(.leading, 26)
        .overlay(alignment: .topLeading) {
            VStack(spacing: 4) {
                Circle()
                    .fill(tint)
                    .frame(width: 7, height: 7)
                    .padding(3)
                    .overlay { Circle().strokeBorder(tint.opacity(0.55)) }
                if !isLast {
                    Rectangle().fill(FarslopeInk.line).frame(width: 1.5)
                }
            }
            .padding(.top, 1)
            .accessibilityHidden(true)
            .allowsHitTesting(false)
        }
    }

    private func goalCard(_ goal: FarslopeGoal, capital: Double?, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack(spacing: 11) {
                FarslopeIconTile(symbol: goal.kind.symbol, tint: tint, size: 40)
                VStack(alignment: .leading, spacing: 3) {
                    Text(goal.title).font(.headline).fixedSize(horizontal: false, vertical: true)
                    Text("\(workspace.currency.amount(goal.amount, compact: true)) target")
                        .font(.subheadline.monospacedDigit()).foregroundStyle(FarslopeInk.muted)
                        .accessibilityLabel("\(workspace.currency.amount(goal.amount)) target")
                }
                Spacer(minLength: 0)
                Image(systemName: "pencil").font(.body.weight(.medium))
                    .foregroundStyle(FarslopeInk.muted).accessibilityHidden(true)
            }

            if let capital {
                let fraction = goal.amount > 0 ? min(max(capital / goal.amount, 0), 1) : 0
                GeometryReader { area in
                    Capsule().fill(FarslopeInk.line)
                    Capsule()
                        .fill(LinearGradient(colors: [tint.opacity(0.6), tint], startPoint: .leading, endPoint: .trailing))
                        .frame(width: area.size.width * fraction)
                }
                .frame(height: 6)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Projected target coverage")
                .accessibilityValue(fraction.formatted(.percent.precision(.fractionLength(0...1))))
                let layout = typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading, spacing: 5)) : AnyLayout(HStackLayout(spacing: 10))
                layout {
                    if capital >= goal.amount {
                        Label("Covered", systemImage: "checkmark.circle.fill")
                    } else {
                        Text("\(workspace.currency.amount(goal.amount - capital, compact: true)) short")
                    }
                    if !typeSize.isAccessibilitySize { Spacer(minLength: 0) }
                    Text("\(workspace.currency.amount(capital, compact: true)) projected")
                        .foregroundStyle(FarslopeInk.muted)
                        .accessibilityLabel("\(workspace.currency.amount(capital)) projected")
                }
                .font(.caption.weight(.medium))
                .foregroundStyle(tint)
            } else {
                Label(workspace.hasBaseline ? "Beyond forecast horizon" : "Awaiting baseline", systemImage: "calendar.badge.clock")
                    .font(.caption.weight(.medium)).foregroundStyle(tint)
            }
        }
        .padding(16)
        .modifier(FarslopeCard())
    }
}

private struct FarslopeCoverageDial: View {
    let covered: Int
    let short: Int
    let total: Int
    @ScaledMetric(relativeTo: .body) private var diameter = 109

    var body: some View {
        ZStack {
            Canvas { context, size in
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                let radius = size.width / 2 - 12
                var ticks = Path()
                for index in 0..<48 {
                    let angle = Double(index) * Double.pi / 24
                    let length = index.isMultiple(of: 4) ? 5.0 : 2.5
                    ticks.move(to: CGPoint(x: center.x + cos(angle) * (radius + 7), y: center.y + sin(angle) * (radius + 7)))
                    ticks.addLine(to: CGPoint(x: center.x + cos(angle) * (radius + 7 + length), y: center.y + sin(angle) * (radius + 7 + length)))
                }
                context.stroke(ticks, with: .color(FarslopeInk.muted.opacity(0.5)), lineWidth: 1)

                let segments = total <= 24 ? total : 3
                let ends = [covered, covered + short, total]
                let tints = [FarslopeInk.mint, FarslopeInk.amber, FarslopeInk.iris]
                var start = 0
                for index in 0..<segments {
                    let end = total <= 24 ? index + 1 : ends[index]
                    guard end > start else { continue }
                    let color = tints[end <= covered ? 0 : end <= covered + short ? 1 : 2]
                    let span = Double(end - start) / Double(total) * 360
                    let angle = Double(start) / Double(total) * 360 - 90
                    let gap = min(2, span * 0.1)
                    var arc = Path()
                    if end - start == total {
                        arc.addEllipse(in: CGRect(origin: .zero, size: size).insetBy(dx: 12, dy: 12))
                    } else {
                        arc.addArc(center: center, radius: radius, startAngle: .degrees(angle + gap),
                                   endAngle: .degrees(angle + span - gap), clockwise: false)
                    }
                    context.stroke(arc, with: .linearGradient(
                        Gradient(colors: [color, color.opacity(0.67)]),
                        startPoint: .zero, endPoint: CGPoint(x: size.width, y: size.height)
                    ), lineWidth: 9)
                    start = end
                }
            }
            VStack(spacing: 0) {
                Text(covered.formatted())
                    .font(.system(.title, design: .rounded, weight: .bold)).monospacedDigit()
                    .contentTransition(.numericText())
                Text("of \(total)").font(.caption.weight(.medium)).foregroundStyle(FarslopeInk.muted)
            }
            .lineLimit(1).minimumScaleFactor(0.5)
            .padding(23)
        }
        .frame(width: min(diameter, 165), height: min(diameter, 165))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(covered) of \(total) goals covered")
    }
}

enum FarslopeSignalTapeC {
    static let bits: [UInt8] = [
        0, 0, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 1,
        0, 1, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0, 1, 0, 0, 1,
        0, 0, 1, 0, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 0,
        0, 0, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 1, 1, 1,
        0, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 0, 0, 0, 0, 1,
        0, 1, 1, 1, 0, 1, 0, 0, 0, 1, 1, 0, 0, 1, 0, 1
    ]
}
