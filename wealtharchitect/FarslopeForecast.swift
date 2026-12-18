import Charts
import SwiftUI

struct FarslopeTraceChart: View {
    let main: FarslopeBalanceSeries
    var alternate: FarslopeBalanceSeries?
    var checkpoints: Set<Int> = []
    let currency: FarslopeCurrency
    let monthLabel: (Int) -> String
    @Binding var selection: Int?
    @ScaledMetric(relativeTo: .body) private var chartHeight = 174

    private var lastMonth: Int { main.lastMonth }
    private var currentMonth: Int { min(max(selection ?? lastMonth, 0), lastMonth) }
    private var ticks: [Int] { [0, lastMonth / 3, lastMonth * 2 / 3, lastMonth] }
    private var valueRange: ClosedRange<Double> {
        let low = min(main.limits.lowerBound, alternate?.limits.lowerBound ?? 0)
        let high = max(main.limits.upperBound, alternate?.limits.upperBound ?? 0)
        let padding = max(1, (high - low) * 0.12)
        return (low < 0 ? low - padding : 0)...max(high + padding, 1)
    }

    var body: some View {
        let domain = valueRange

        Chart {
            RuleMark(y: .value("Zero", 0))
                .lineStyle(StrokeStyle(lineWidth: 1))
                .foregroundStyle(FarslopeInk.line)
            RuleMark(x: .value("Month", 0))
                .foregroundStyle(.clear)
        }
        .chartLegend(.hidden)
        .chartXScale(domain: 0...lastMonth)
        .chartYScale(domain: domain)
        .chartXAxis {
            AxisMarks(values: ticks) { value in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 0.6, dash: [2, 5]))
                    .foregroundStyle(FarslopeInk.line)
                AxisValueLabel(anchor: value.as(Int.self) == lastMonth ? .topTrailing : value.as(Int.self) == 0 ? .topLeading : .top) {
                    if let month = value.as(Int.self) {
                        Text(month == 0 ? "Start" : "+\(Double(month) / 12, format: .number.precision(.fractionLength(0...1)))y")
                            .font(.system(.caption2, design: .monospaced))
                            .dynamicTypeSize(...DynamicTypeSize.xxLarge)
                            .foregroundStyle(FarslopeInk.muted)
                    }
                }
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading, values: .automatic(desiredCount: 4)) { value in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 0.6))
                    .foregroundStyle(FarslopeInk.line)
                AxisValueLabel {
                    if let amount = value.as(Double.self) {
                        Text(currency.amount(amount, compact: true))
                            .font(.system(.caption2, design: .monospaced))
                            .dynamicTypeSize(...DynamicTypeSize.xxLarge)
                            .foregroundStyle(FarslopeInk.muted)
                    }
                }
            }
        }
        .chartOverlay { proxy in
            GeometryReader { geometry in
                if let anchor = proxy.plotFrame,
                   let startX = proxy.position(forX: 0), let endX = proxy.position(forX: lastMonth),
                   let lowY = proxy.position(forY: domain.lowerBound), let highY = proxy.position(forY: domain.upperBound) {
                    let frame = geometry[anchor]
                    let scale = FarslopePlotScale(
                        size: frame.size, xStart: startX, xEnd: endX,
                        yLow: lowY, yHigh: highY, domain: domain, lastMonth: lastMonth
                    )
                    ZStack {
                        Color.clear
                        FarslopeTraceLayer(main: main, alternate: alternate, checkpoints: checkpoints, scale: scale)
                            .equatable()
                        cursor(scale)
                    }
                    .frame(width: frame.width, height: frame.height)
                    .contentShape(Rectangle())
                    .simultaneousGesture(SpatialTapGesture().onEnded { event in
                        select(scale.month(at: event.location.x))
                    })
                    .simultaneousGesture(DragGesture(minimumDistance: 10).onChanged { event in
                        if abs(event.translation.width) >= abs(event.translation.height) {
                            select(scale.month(at: event.location.x))
                        }
                    })
                    .position(x: frame.midX, y: frame.midY)
                }
            }
        }
        .frame(height: chartHeight)
        .accessibilityRepresentation {
            Text("Capital chart")
                .accessibilityValue(accessibleValue)
                .accessibilityHint("Adjust to move through the forecast by month")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment: select(currentMonth + 1)
                    case .decrement: select(currentMonth - 1)
                    @unknown default: break
                    }
                }
        }
    }

    private func select(_ month: Int) {
        let selected = min(max(month, 0), lastMonth)
        if selected != currentMonth { selection = selected }
    }

    private func cursor(_ scale: FarslopePlotScale) -> some View {
        let point = scale.point(main.marks[currentMonth])
        return ZStack {
            Path { path in
                path.move(to: CGPoint(x: point.x, y: 0))
                path.addLine(to: CGPoint(x: point.x, y: scale.size.height))
            }
            .stroke(FarslopeInk.mint.opacity(0.48), style: StrokeStyle(lineWidth: 1, dash: [3, 4]))

            Circle()
                .fill(FarslopeInk.mint)
                .frame(width: 10, height: 10)
                .overlay { Circle().strokeBorder(FarslopeInk.surface, lineWidth: 1.6) }
                .background { Circle().fill(FarslopeInk.mint.opacity(0.2)).frame(width: 21, height: 21) }
                .position(point)

            if let alternate, alternate.marks.indices.contains(currentMonth) {
                Circle()
                    .fill(FarslopeInk.amber)
                    .frame(width: 9, height: 9)
                    .overlay { Circle().strokeBorder(FarslopeInk.surface, lineWidth: 1.4) }
                    .background { Circle().fill(FarslopeInk.amber.opacity(0.16)).frame(width: 19, height: 19) }
                    .position(scale.point(alternate.marks[currentMonth]))
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var accessibleValue: String {
        let first = main.marks[currentMonth].capital
        var value = "\(monthLabel(currentMonth)), \(currency.amount(first))"
        if let alternate, alternate.marks.indices.contains(currentMonth) {
            value += ", second path \(currency.amount(alternate.marks[currentMonth].capital))"
        }
        return value
    }
}

struct FarslopePlotScale: Equatable {
    let size: CGSize
    let xStart: CGFloat
    let xEnd: CGFloat
    let yLow: CGFloat
    let yHigh: CGFloat
    let domain: ClosedRange<Double>
    let lastMonth: Int

    func point(_ mark: FarslopeBalanceMark) -> CGPoint {
        let monthFraction = Double(mark.month) / Double(lastMonth)
        let valueFraction = (mark.capital - domain.lowerBound) / (domain.upperBound - domain.lowerBound)
        return CGPoint(x: xStart + (xEnd - xStart) * monthFraction, y: yLow + (yHigh - yLow) * valueFraction)
    }

    func month(at x: CGFloat) -> Int {
        guard xEnd > xStart else { return 0 }
        let fraction = min(max((x - xStart) / (xEnd - xStart), 0), 1)
        return Int((fraction * Double(lastMonth)).rounded())
    }
}

private struct FarslopeTraceLayer: View, Equatable {
    let main: FarslopeBalanceSeries
    let alternate: FarslopeBalanceSeries?
    let checkpoints: Set<Int>
    let scale: FarslopePlotScale

    var body: some View {
        Canvas(rendersAsynchronously: true) { context, size in
            let line = Path { $0.addLines(main.marks.map { scale.point($0) }) }
            if alternate == nil {
                let zero = scale.point(.init(month: 0, capital: 0)).y
                var fill = line
                fill.addLine(to: CGPoint(x: scale.xEnd, y: zero))
                fill.addLine(to: CGPoint(x: scale.xStart, y: zero))
                fill.closeSubpath()
                context.fill(fill, with: .linearGradient(
                    Gradient(colors: [FarslopeInk.mint.opacity(0.42), FarslopeInk.mint.opacity(0.12), FarslopeInk.tide.opacity(0.02)]),
                    startPoint: .zero, endPoint: CGPoint(x: 0, y: size.height)
                ))
            }
            context.stroke(line, with: .color(FarslopeInk.mint.opacity(0.085)),
                           style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
            context.stroke(line, with: .linearGradient(
                Gradient(colors: [FarslopeInk.sky, FarslopeInk.mint, FarslopeInk.mint]),
                startPoint: .zero, endPoint: CGPoint(x: size.width, y: 0)),
                           style: StrokeStyle(lineWidth: 2.8, lineCap: .round, lineJoin: .round))

            if let alternate {
                let second = Path { $0.addLines(alternate.marks.map { scale.point($0) }) }
                context.stroke(second, with: .color(FarslopeInk.amber),
                               style: StrokeStyle(lineWidth: 2.1, lineCap: .round, dash: [5, 4]))
            }

            for month in checkpoints where main.marks.indices.contains(month) {
                let center = scale.point(main.marks[month])
                let diamond = Path { path in
                    path.addLines([
                        CGPoint(x: center.x, y: center.y - 4.3),
                        CGPoint(x: center.x + 4.3, y: center.y),
                        CGPoint(x: center.x, y: center.y + 4.3),
                        CGPoint(x: center.x - 4.3, y: center.y)
                    ])
                    path.closeSubpath()
                }
                context.stroke(diamond, with: .color(FarslopeInk.surface), lineWidth: 2)
                context.fill(diamond, with: .color(FarslopeInk.amber))
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

struct FarslopeForecastView: View {
    let workspace: FarslopeWorkspace
    @Bindable var coordinator: FarslopeCoordinator
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        FarslopePage {
            if workspace.hasBaseline {
                let series = workspace.series(for: coordinator.forecastPath)
                FarslopeHeader(
                    title: "Capital forecast", scene: .dawn,
                    action: { coordinator.present(.baseline) },
                    actionSymbol: "slider.horizontal.3", actionLabel: "Edit baseline"
                )
                FarslopeForecastCard(
                    series: series, goalMonths: Set(workspace.goals.map(\.month)),
                    workspace: workspace, path: $coordinator.forecastPath
                )
                if let shortfall = series.firstDeficitMonth {
                    Label("First projected deficit in \(workspace.label(shortfall))", systemImage: "exclamationmark.circle")
                        .font(.footnote.weight(.medium)).foregroundStyle(FarslopeInk.coral)
                        .padding(.horizontal, 2)
                }
                baselineSummary
                scenarioLink
            } else {
                FarslopeHeader(title: "Capital forecast")
                FarslopeEmpty(
                    symbol: "chart.line.uptrend.xyaxis", title: "Start with your numbers",
                    detail: "Enter your savings, monthly income and spending to see how your capital could change over time.",
                    actionTitle: "Set up baseline", scene: .dawn
                ) { coordinator.present(.baseline) }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var scenarioLink: some View {
        Button {
            coordinator.open(.scenarios)
        } label: {
            HStack(spacing: 10) {
                Image(systemName: "arrow.triangle.branch").foregroundStyle(FarslopeInk.iris)
                Text("Explore scenarios").font(.headline)
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.subheadline.weight(.bold)).frame(width: 34, height: 34)
                    .background(FarslopeInk.backdrop.opacity(0.7), in: Circle())
            }
            .padding(.horizontal, 18)
            .frame(minHeight: 61)
            .background(alignment: .trailing) {
                FarslopeVista(scene: .fork)
                    .frame(width: 200)
                    .mask(LinearGradient(colors: [.clear, .white.opacity(0.9)], startPoint: .leading, endPoint: .trailing))
            }
            .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
            .modifier(FarslopeCard())
            .contentShape(Rectangle())
        }
    }

    private var baselineSummary: some View {
        let baseline = workspace.baseline
        let net = baseline.monthlyIncome - baseline.monthlySpending
        let netTint = net < 0 ? FarslopeInk.coral : FarslopeInk.mint
        let layout = typeSize.isAccessibilitySize ? AnyLayout(VStackLayout(alignment: .leading, spacing: 6)) : AnyLayout(HStackLayout(spacing: 8))
        return Button {
            coordinator.present(.baseline)
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Baseline").font(.headline)
                    Spacer()
                    Label("Edit", systemImage: "pencil")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(FarslopeInk.mint)
                }
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 9) {
                        baselineFigures
                    }
                    VStack(alignment: .leading, spacing: 14) {
                        baselineFigures
                    }
                }
                Divider().overlay(FarslopeInk.line)
                layout {
                    Image(systemName: net < 0 ? "arrow.down.right" : net == 0 ? "minus" : "arrow.up.right")
                        .font(.caption.weight(.bold)).foregroundStyle(netTint)
                    Text(net < 0 ? "Monthly shortfall" : "Monthly surplus")
                        .font(.subheadline).foregroundStyle(FarslopeInk.muted)
                    if !typeSize.isAccessibilitySize { Spacer() }
                    Text(workspace.currency.amount(abs(net)))
                        .font(.system(.headline, design: .rounded)).monospacedDigit()
                        .foregroundStyle(netTint)
                }
            }
            .padding(18)
            .contentShape(Rectangle())
            .modifier(FarslopeCard())
        }
        .accessibilityIdentifier("forecast.baseline")
    }

    @ViewBuilder private var baselineFigures: some View {
        let baseline = workspace.baseline
        summaryMetric("Start", baseline.openingCapital, "wallet.pass", FarslopeInk.sky)
        summaryMetric("Income", baseline.monthlyIncome, "arrow.down.left", FarslopeInk.mint)
        summaryMetric("Spending", baseline.monthlySpending, "arrow.up.right", FarslopeInk.amber)
    }

    private func summaryMetric(_ title: String, _ amount: Double, _ icon: String, _ tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 5) {
                Image(systemName: icon).foregroundStyle(tint).font(.caption.weight(.semibold))
                Text(title).foregroundStyle(FarslopeInk.muted).font(.caption)
            }
            Text(workspace.currency.amount(amount, compact: abs(amount) >= 100_000))
                .font(.system(.title3, design: .rounded, weight: .semibold)).tracking(-0.4)
                .monospacedDigit().foregroundStyle(FarslopeInk.label)
                .accessibilityLabel(workspace.currency.amount(amount))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct FarslopeForecastCard: View {
    let series: FarslopeBalanceSeries
    let goalMonths: Set<Int>
    let workspace: FarslopeWorkspace
    @Binding var path: FarslopePath
    @State private var selectedMonth: Int?
    @ScaledMetric(relativeTo: .largeTitle) private var amountSize: CGFloat = 44
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let finalMonth = series.lastMonth
        let activeMonth = min(max(selectedMonth ?? finalMonth, 0), finalMonth)
        let capital = series.marks[activeMonth].capital
        let difference = capital - workspace.baseline.openingCapital
        let changeSymbol = difference < 0 ? "arrow.down.right" : difference > 0 ? "arrow.up.right" : "minus"
        let changeTint = difference < 0 ? FarslopeInk.coral : FarslopeInk.mint

        let stacked = typeSize.isAccessibilitySize
        let paths = stacked ? AnyLayout(VStackLayout(alignment: .leading, spacing: 10)) : AnyLayout(HStackLayout(spacing: 14))
        let legend = stacked ? AnyLayout(VStackLayout(alignment: .leading, spacing: 7)) : AnyLayout(HStackLayout(spacing: 7))
        return VStack(alignment: .leading, spacing: 11) {
            paths {
                if workspace.scenarios.isEmpty {
                    Label("Baseline", systemImage: "scope")
                        .font(.subheadline.weight(.semibold)).foregroundStyle(FarslopeInk.mint)
                    if !stacked { Spacer(minLength: 0) }
                } else {
                    FarslopePathPicker(label: "Forecast path", selection: $path, workspace: workspace)
                }
                Label(workspace.label(activeMonth), systemImage: "calendar")
                    .font(.footnote.weight(.medium)).foregroundStyle(FarslopeInk.muted)
                    .monospacedDigit().layoutPriority(1)
            }
            VStack(alignment: .leading, spacing: 6) {
                FarslopeKicker("Projected capital", tint: FarslopeInk.mint)
                Text(workspace.currency.amount(capital))
                    .font(.system(size: amountSize, weight: .semibold, design: .rounded))
                    .tracking(-1.6).monospacedDigit()
                    .lineLimit(1).minimumScaleFactor(0.43)
                    .accessibilityIdentifier("forecast.amount")
                legend {
                    HStack(spacing: 4) {
                        Image(systemName: changeSymbol)
                            .font(.caption2.weight(.bold))
                        Text(workspace.currency.amount(abs(difference), compact: true))
                            .font(.caption.weight(.semibold)).monospacedDigit()
                            .lineLimit(1).minimumScaleFactor(0.65)
                    }
                    .foregroundStyle(changeTint)
                    .padding(.horizontal, 9).padding(.vertical, 5)
                    .background(changeTint.opacity(0.12), in: Capsule())
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Change from start \(workspace.currency.amount(difference))")
                    Text("from start").font(.caption).foregroundStyle(FarslopeInk.muted)
                    if !stacked { Spacer(minLength: 0) }
                    if goalMonths.contains(where: { $0 <= finalMonth }) {
                        HStack(spacing: 6) {
                            Image(systemName: "diamond.fill").font(.system(size: 8)).foregroundStyle(FarslopeInk.amber)
                            Text("Goal dates").foregroundStyle(FarslopeInk.muted).font(.caption)
                        }
                    }
                }
            }

            FarslopeTraceChart(
                main: series, checkpoints: goalMonths, currency: workspace.currency,
                monthLabel: workspace.label, selection: $selectedMonth
            )

            FarslopeMonthStops(horizon: finalMonth, selection: $selectedMonth)
        }
        .padding(18)
        .background {
            RadialGradient(colors: [FarslopeInk.tide.opacity(0.38), .clear],
                           center: .topTrailing, startRadius: 0, endRadius: 280)
                .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
        }
        .modifier(FarslopeCard(border: FarslopeInk.tide))
    }
}

private struct FarslopeMonthStops: View {
    let horizon: Int
    @Binding var selection: Int?
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private var stops: [Int] {
        let candidates = horizon <= 24 ? [3, 6, 12, 18] : [12, 36, 60, 120, 180, 240]
        let earlier = candidates.filter { $0 < horizon }
        return [0] + (earlier.count > 3 ? [earlier[0], earlier[earlier.count / 2], earlier[earlier.count - 1]] : earlier) + [horizon]
    }

    var body: some View {
        let columns = dynamicTypeSize.isAccessibilitySize ? 2 : stops.count
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 3), count: columns), spacing: 3) {
            ForEach(stops, id: \.self) { month in
                let selected = min(selection ?? horizon, horizon) == month
                Button {
                    selection = month == horizon ? nil : month
                } label: {
                    Text(month == 0 ? "Start" : month % 12 == 0 ? "\(month / 12)Y" : "\(month)M")
                        .font(.system(.footnote, design: .rounded, weight: .semibold))
                        .foregroundStyle(selected ? FarslopeInk.backdrop : FarslopeInk.muted)
                        .lineLimit(1).minimumScaleFactor(0.72)
                        .frame(maxWidth: .infinity, minHeight: 33)
                        .background(selected ? FarslopeInk.mint : .clear, in: Capsule())
                        .frame(minHeight: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel(month == horizon ? "Jump to end" : month == 0 ? "Start" : "Month \(month)")
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .padding(.horizontal, 5)
        .background(FarslopeInk.backdrop.opacity(0.56), in: RoundedRectangle(cornerRadius: dynamicTypeSize.isAccessibilitySize ? 18 : 24))
    }
}

struct FarslopeComparisonView: View {
    let workspace: FarslopeWorkspace
    @Bindable var coordinator: FarslopeCoordinator

    var body: some View {
        let left = workspace.series(for: coordinator.comparisonLeft)
        let right = workspace.series(for: coordinator.comparisonRight)

        FarslopePage {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    FarslopeKicker("Projection paths")
                    Spacer()
                    Button {
                        let first = coordinator.comparisonLeft
                        coordinator.comparisonLeft = coordinator.comparisonRight
                        coordinator.comparisonRight = first
                    } label: {
                        Label("Swap", systemImage: "arrow.up.arrow.down")
                            .font(.subheadline.weight(.semibold))
                            .frame(minHeight: 44)
                    }
                    .accessibilityLabel("Swap paths")
                    .disabled(coordinator.comparisonLeft == coordinator.comparisonRight)
                }
                FarslopePathPicker(label: "First path", selection: $coordinator.comparisonLeft, workspace: workspace)
                FarslopePathPicker(label: "Second path", selection: $coordinator.comparisonRight, workspace: workspace, tint: FarslopeInk.amber)
            }

            FarslopeComparisonReadout(
                left: left, right: right, leftName: workspace.title(for: coordinator.comparisonLeft),
                rightName: workspace.title(for: coordinator.comparisonRight), currency: workspace.currency,
                monthLabel: workspace.label
            )
        }
        .modifier(FarslopeReadoutBar(title: "Compare paths"))
        .onAppear(perform: recordIfDistinct)
        .onChange(of: coordinator.comparisonLeft) { recordIfDistinct() }
        .onChange(of: coordinator.comparisonRight) { recordIfDistinct() }
    }

    private func recordIfDistinct() {
        if coordinator.comparisonLeft != coordinator.comparisonRight { workspace.recordComparison() }
    }
}

private struct FarslopeComparisonReadout: View {
    let left: FarslopeBalanceSeries
    let right: FarslopeBalanceSeries
    let leftName: String
    let rightName: String
    let currency: FarslopeCurrency
    let monthLabel: (Int) -> String
    @State private var selectedMonth: Int?

    var body: some View {
        let month = min(max(selectedMonth ?? left.lastMonth, 0), left.lastMonth)
        let difference = right.marks[month].capital - left.marks[month].capital

        VStack(alignment: .leading, spacing: FarslopeMetrics.gutter) {
            VStack(alignment: .leading, spacing: 12) {
                FarslopeKicker("Capital in \(monthLabel(month))", tint: FarslopeInk.mint)
                FarslopeTraceChart(
                    main: left, alternate: right, currency: currency,
                    monthLabel: monthLabel, selection: $selectedMonth
                )
                FarslopeMonthStops(horizon: left.lastMonth, selection: $selectedMonth)
                comparisonValue(leftName, left.marks[month].capital, FarslopeInk.mint)
                Divider().overlay(FarslopeInk.line)
                comparisonValue(rightName, right.marks[month].capital, FarslopeInk.amber)
            }
            .padding(18)
            .modifier(FarslopeCard())

            VStack(alignment: .leading, spacing: 8) {
                FarslopeKicker("Difference", tint: FarslopeInk.iris)
                Text(currency.amount(abs(difference)))
                    .font(.system(.largeTitle, design: .rounded, weight: .semibold)).monospacedDigit()
                    .lineLimit(1).minimumScaleFactor(0.55).tracking(-1.2)
                Text(difference == 0 ? "Both paths have the same capital." :
                        "\(difference > 0 ? rightName : leftName) has more projected capital in \(monthLabel(month)).")
                    .font(.subheadline).foregroundStyle(FarslopeInk.label)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(alignment: .trailing) {
                FarslopeVista(scene: .fork)
                    .frame(width: 223)
                    .mask(LinearGradient(stops: [
                        .init(color: .clear, location: 0), .init(color: .white.opacity(0.47), location: 1)
                    ], startPoint: .leading, endPoint: .trailing))
            }
            .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
            .modifier(FarslopeCard())
        }
    }

    private func comparisonValue(_ title: String, _ capital: Double, _ tint: Color) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Circle().fill(tint).frame(width: 8, height: 8)
            Text(title).font(.subheadline.weight(.medium))
            Spacer(minLength: 5)
            Text(currency.amount(capital))
                .font(.system(.headline, design: .rounded)).monospacedDigit().lineLimit(1)
                .minimumScaleFactor(0.6).layoutPriority(1)
        }
        .accessibilityElement(children: .combine)
    }
}
