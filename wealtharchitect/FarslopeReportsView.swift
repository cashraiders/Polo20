import Charts
import SwiftUI
import UniformTypeIdentifiers

struct FarslopeReportDocument: FileDocument {
    static let readableContentTypes: [UTType] = [.commaSeparatedText]
    let data: Data

    init(csv: String) { data = Data(csv.utf8) }

    init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.data = data
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}

struct FarslopeReportsView: View {
    let workspace: FarslopeWorkspace
    @Bindable var coordinator: FarslopeCoordinator
    @State private var selectedYear = 1
    @State private var category: FarslopeReportGroup?
    @State private var query = ""
    @FocusState private var searchFocused: Bool
    @State private var focusedMeasure: FarslopeAnnualMeasure?
    @State private var exportDocument: FarslopeReportDocument?
    @State private var exportFilename = "Farslope-Annual-Report"
    @State private var isExporting = false
    @State private var exportFailure: String?
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        Group {
            if workspace.hasBaseline {
                let report = workspace.report(for: coordinator.reportPath)
                let year = min(selectedYear, workspace.baseline.years)
                let measures = filteredMeasures
                FarslopePage {
                    FarslopeHeader(
                        title: "Annual reports", scene: .night,
                        action: { export(report) }, actionSymbol: "square.and.arrow.up",
                        actionLabel: "Export CSV"
                    )
                    reportControls(year: year, report: report)
                    filters

                    if measures.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("No matching metrics").font(.headline)
                            Button("Clear filters") {
                                query = ""
                                category = nil
                                searchFocused = false
                            }
                            .frame(minHeight: 44)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .modifier(FarslopeCard())
                    }

                    ForEach(FarslopeReportGroup.allCases) { group in
                        let section = measures.filter { $0.info.group == group }
                        if !section.isEmpty {
                            measureSection(group, measures: section, period: year, report: report)
                        }
                    }
                }
                .sheet(item: $focusedMeasure) { measure in
                    NavigationStack {
                        FarslopeMetricHistory(
                            measure: measure, report: report, year: year,
                            pathTitle: workspace.title(for: coordinator.reportPath),
                            currency: workspace.currency
                        )
                    }
                    .preferredColorScheme(.dark)
                    .presentationDragIndicator(.visible)
                }
            } else {
                FarslopePage {
                    FarslopeHeader(title: "Annual reports")
                    FarslopeEmpty(
                        symbol: "chart.bar.xaxis", title: "Your year in numbers",
                        detail: "Set a baseline to explore yearly balances, income and spending. Export the full forecast as a CSV.",
                        actionTitle: "Set up baseline", scene: .night
                    ) { coordinator.present(.baseline) }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .scrollDismissesKeyboard(.interactively)
        .onChange(of: workspace.baseline.years) { _, limit in
            selectedYear = min(selectedYear, limit)
        }
        .fileExporter(
            isPresented: $isExporting, document: exportDocument,
            contentType: .commaSeparatedText, defaultFilename: exportFilename
        ) { result in
            if case let .failure(error) = result,
               (error as NSError).code != NSUserCancelledError {
                exportFailure = error.localizedDescription
            }
            exportDocument = nil
        }
        .alert("Couldn’t export report", isPresented: Binding(
            get: { exportFailure != nil }, set: { if !$0 { exportFailure = nil } }
        )) {
            Button("OK") { exportFailure = nil }
        } message: {
            Text(exportFailure ?? "")
        }
    }

    private var filteredMeasures: [FarslopeAnnualMeasure] {
        let filter = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return FarslopeAnnualMeasure.allCases.filter { measure in
            let info = measure.info
            return (category == nil || info.group == category)
                && (filter.isEmpty || info.title.localizedCaseInsensitiveContains(filter)
                    || info.detail.localizedCaseInsensitiveContains(filter))
        }
    }

    private func reportControls(year: Int, report: FarslopeAnnualReport) -> some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 10))
            : AnyLayout(HStackLayout(spacing: 10))
        let closing = report.value(in: year, measure: .closingCapital)
        let growth = report.value(in: year, measure: .balanceGrowthPercent)

        return VStack(alignment: .leading, spacing: 16) {
            layout {
                if workspace.scenarios.isEmpty {
                    Label("Baseline", systemImage: "scope")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    FarslopePathPicker(label: "Report path", selection: $coordinator.reportPath, workspace: workspace)
                }
                yearPicker(report.availableYears)
            }

            VStack(alignment: .leading, spacing: 6) {
                let heading = FarslopeKicker("Closing capital", tint: FarslopeInk.mint)
                ViewThatFits(in: .horizontal) {
                    HStack { heading; Spacer(minLength: 10); periodLabel(year) }
                    VStack(alignment: .leading, spacing: 5) { heading; periodLabel(year) }
                }
                layout {
                    Text(closing.map { workspace.currency.amount($0) } ?? "N/A")
                        .font(.system(.largeTitle, design: .rounded, weight: .semibold))
                        .monospacedDigit().tracking(-1.25)
                        .lineLimit(1).minimumScaleFactor(0.52)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityIdentifier("reports.closing")
                    if let growth {
                        let amount = FarslopeReportUnit.percent.display(growth, currency: workspace.currency)
                        let tint = growth < 0 ? FarslopeInk.coral : FarslopeInk.mint
                        Text(growth > 0 ? "+\(amount)" : amount)
                            .font(.system(.footnote, design: .rounded, weight: .semibold)).monospacedDigit()
                            .foregroundStyle(tint)
                            .padding(.horizontal, 9).padding(.vertical, 5)
                            .background(tint.opacity(0.12), in: Capsule())
                            .accessibilityLabel("Capital growth \(amount)")
                    }
                }
            }

            if report.availableYears.count > 1 {
                FarslopeYearChart(report: report, measure: .closingCapital, currency: workspace.currency,
                                  selection: $selectedYear)
            }
        }
        .padding(17)
        .modifier(FarslopeCard())
    }

    private func periodLabel(_ year: Int) -> some View {
        Text("\(workspace.label((year - 1) * 12 + 1)) – \(workspace.label(year * 12))")
            .font(.caption.weight(.medium)).foregroundStyle(FarslopeInk.muted)
            .fixedSize(horizontal: false, vertical: true)
    }

    private func yearPicker(_ years: Range<Int>) -> some View {
        FarslopeYearPicker(
            title: "Reporting year", years: years,
            reportingPeriod: true, selection: $selectedYear
        )
        .accessibilityIdentifier("reports.year")
    }

    private var filters: some View {
        HStack(spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(FarslopeInk.muted).accessibilityHidden(true)
                TextField("Search metrics", text: $query, prompt: Text("Search metrics").foregroundStyle(FarslopeInk.muted))
                    .font(.subheadline)
                    .focused($searchFocused)
                    .submitLabel(.done)
                    .onSubmit { searchFocused = false }
                    .accessibilityIdentifier("reports.search")
                if !query.isEmpty {
                    Button { query = "" } label: {
                        Image(systemName: "xmark.circle.fill")
                            .frame(width: 44, height: 44)
                    }
                    .accessibilityLabel("Clear metric search")
                }
            }
            .modifier(FarslopeFieldFrame())

            Menu {
                Picker("Metric category", selection: $category) {
                    Text("All categories").tag(nil as FarslopeReportGroup?)
                    ForEach(FarslopeReportGroup.allCases) { group in
                        Label(group.rawValue, systemImage: group.symbol).tag(Optional(group))
                    }
                }
            } label: {
                Image(systemName: category?.symbol ?? "line.3.horizontal.decrease")
                    .font(.body.weight(.medium))
                    .foregroundStyle(category == nil ? FarslopeInk.label : FarslopeInk.backdrop)
                    .frame(minWidth: 46, minHeight: 46)
                    .background(category == nil ? FarslopeInk.raised : FarslopeInk.mint, in: Circle())
            }
            .accessibilityLabel("Metric category")
            .accessibilityValue(category?.rawValue ?? "All categories")
        }
    }

    private func measureSection(
        _ group: FarslopeReportGroup, measures: [FarslopeAnnualMeasure],
        period: Int, report: FarslopeAnnualReport
    ) -> some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack(spacing: 9) {
                Image(systemName: group.symbol)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(FarslopeInk.mint)
                    .accessibilityHidden(true)
                Text(group.rawValue)
                    .font(.headline).tracking(-0.3)
                    .accessibilityAddTraits(.isHeader)
            }
            .padding(.leading, 3)
            LazyVStack(spacing: 0) {
                ForEach(measures) { measure in
                    if measure != measures.first {
                        Divider().overlay(FarslopeInk.line).padding(.horizontal, 16)
                    }
                    Button {
                        focusedMeasure = measure
                    } label: {
                        let figure = report.value(in: period, measure: measure)
                        let title = Text(measure.info.title)
                            .font(.subheadline).foregroundStyle(FarslopeInk.muted)
                        let value = Text(figure.map {
                            measure.info.unit.display($0, currency: workspace.currency)
                        } ?? "N/A")
                            .font(.system(.subheadline, design: .rounded, weight: .semibold)).monospacedDigit()
                            .foregroundStyle((figure ?? 0) < 0 ? FarslopeInk.coral : FarslopeInk.label)
                        HStack(spacing: 10) {
                            ViewThatFits(in: .horizontal) {
                                HStack { title; Spacer(minLength: 8); value }
                                VStack(alignment: .leading, spacing: 4) { title; value }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            Image(systemName: "chevron.right")
                                .font(.caption2.weight(.semibold)).foregroundStyle(FarslopeInk.muted)
                                .accessibilityHidden(true)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 11)
                        .frame(minHeight: 51)
                        .contentShape(Rectangle())
                    }
                    .accessibilityHint("Opens the definition and values across years")
                    .accessibilityIdentifier("reports.metric.\(measure.rawValue)")
                }
            }
            .modifier(FarslopeCard())
        }
    }

    private func export(_ report: FarslopeAnnualReport) {
        searchFocused = false
        let timestamp = Date.now.formatted(.iso8601.dateSeparator(.omitted).timeSeparator(.omitted))
        exportFilename = "Farslope-Report-\(timestamp)"
        exportDocument = FarslopeReportDocument(csv: report.csv(
            path: workspace.title(for: coordinator.reportPath),
            currency: workspace.currency, anchor: workspace.notebook.anchor
        ))
        isExporting = true
    }
}

private struct FarslopeYearChart: View {
    let report: FarslopeAnnualReport
    let measure: FarslopeAnnualMeasure
    let currency: FarslopeCurrency
    var showsScale = false
    @Binding var selection: Int
    @Environment(\.dynamicTypeSize) private var typeSize

    private var count: Int { report.availableYears.count }
    private var selected: Int { min(max(1, selection), count) }

    private var ticks: [Double] {
        if count == 1 { return [1] }
        if typeSize.isAccessibilitySize { return [1, Double(count)] }
        if count <= 4 { return report.availableYears.map(Double.init) }
        return [1, (count + 1) / 2, count].map(Double.init)
    }

    var body: some View {
        let figures = report.availableYears.map { year in
            (year: year, value: report.value(in: year, measure: measure))
        }
        let values = figures.compactMap(\.value)
        let low = min(values.min() ?? 0, 0)
        let high = max(values.max() ?? 0, 0)
        let padding = (high - low) * 0.1
        let domain = low == high ? -1.0...1.0 : (low - padding)...(high + padding)
        let width = min(24, (showsScale ? 120.0 : 165.0) / Double(max(1, count)))
        let current = report.value(in: selected, measure: measure)
        let formatted = current.map { measure.info.unit.display($0, currency: currency) } ?? "N/A"

        Chart {
            RuleMark(y: .value("Zero", 0))
                .foregroundStyle(FarslopeInk.line)
            RuleMark(x: .value("Selected year", Double(selected)))
                .lineStyle(StrokeStyle(lineWidth: 1, dash: [2, 4]))
                .foregroundStyle(FarslopeInk.amber.opacity(0.5))
            ForEach(figures, id: \.year) { item in
                if let value = item.value {
                    let active = item.year == selected
                    let tint = active ? FarslopeInk.amber : (value < 0 ? FarslopeInk.coral : FarslopeInk.mint)
                    BarMark(
                        x: .value("Year", Double(item.year)),
                        y: .value(measure.info.title, value),
                        width: .fixed(width)
                    )
                    .cornerRadius(min(width * 0.5, 5))
                    .foregroundStyle(LinearGradient(
                        colors: [tint.opacity(active ? 1 : 0.78), tint.opacity(active ? 0.58 : 0.16)],
                        startPoint: value < 0 ? .bottom : .top, endPoint: value < 0 ? .top : .bottom
                    ))
                    if active || value == 0 {
                        PointMark(x: .value("Year", Double(item.year)), y: .value(measure.info.title, value))
                            .symbol {
                                Circle().fill(tint)
                                    .frame(width: active ? 9 : 4, height: active ? 9 : 4)
                                    .overlay { if active { Circle().stroke(FarslopeInk.surface, lineWidth: 1.5) } }
                                    .background { if active { Circle().fill(tint.opacity(0.18)).padding(-4) } }
                            }
                    }
                }
            }
        }
        .chartLegend(.hidden)
        .chartYScale(domain: domain)
        .chartXScale(domain: 0.5...(Double(count) + 0.5), range: .plotDimension(startPadding: 13, endPadding: 13))
        .chartXAxis {
            AxisMarks(values: ticks) { axis in
                AxisValueLabel(anchor: .top) {
                    if let index = axis.as(Double.self) {
                        Text("Y\(Int(index))")
                            .font(.caption2.monospacedDigit().weight(.medium))
                            .foregroundStyle(Int(index) == selected ? FarslopeInk.amber : FarslopeInk.muted)
                            .padding(.top, 3)
                    }
                }
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading, values: .automatic(desiredCount: 3)) { axis in
                AxisGridLine(stroke: StrokeStyle(lineWidth: 0.6, dash: [2, 4]))
                    .foregroundStyle(FarslopeInk.line)
                if showsScale && !typeSize.isAccessibilitySize {
                    AxisValueLabel {
                        if let value = axis.as(Double.self) {
                            Text(measure.info.unit == .money
                                 ? currency.amount(value, compact: true)
                                 : measure.info.unit.display(value, currency: currency))
                                .font(.caption2).foregroundStyle(FarslopeInk.muted)
                        }
                    }
                }
            }
        }
        .chartOverlay { proxy in
            GeometryReader { geometry in
                if let anchor = proxy.plotFrame {
                    let bounds = geometry[anchor]
                    Rectangle().fill(.clear).contentShape(Rectangle())
                        .frame(width: bounds.width, height: bounds.height)
                        .simultaneousGesture(SpatialTapGesture().onEnded {
                            select($0.location.x, using: proxy)
                        })
                        .simultaneousGesture(DragGesture(minimumDistance: 10).onChanged {
                            if abs($0.translation.width) > abs($0.translation.height) {
                                select($0.location.x, using: proxy)
                            }
                        })
                        .position(x: bounds.midX, y: bounds.midY)
                }
            }
        }
        .frame(height: showsScale ? 179 : 116)
        .accessibilityRepresentation {
            Text("\(measure.info.title) by year")
                .accessibilityValue("Year \(selected), \(formatted)")
                .accessibilityHint("Adjust to select a year")
                .accessibilityAdjustableAction { direction in
                    switch direction {
                    case .increment: selection = min(count, selected + 1)
                    case .decrement: selection = max(1, selected - 1)
                    @unknown default: break
                    }
                }
        }
    }

    private func select(_ x: CGFloat, using proxy: ChartProxy) {
        guard let position = proxy.value(atX: x, as: Double.self) else { return }
        let year = max(1, min(Int(position.rounded()), count))
        if selected != year { selection = year }
    }
}

struct FarslopeMetricHistory: View {
    let measure: FarslopeAnnualMeasure
    let report: FarslopeAnnualReport
    let year: Int
    let pathTitle: String
    let currency: FarslopeCurrency
    @State private var inspectedYear: Int?

    var body: some View {
        let period = min(inspectedYear ?? year, report.availableYears.upperBound - 1)
        let current = report.value(in: period, measure: measure)
        FarslopePage {
            VStack(alignment: .leading, spacing: 8) {
                FarslopeKicker(pathTitle, tint: FarslopeInk.mint)
                Text(measure.info.title).font(.largeTitle.weight(.semibold)).tracking(-1)
                    .accessibilityAddTraits(.isHeader)
                Text(measure.info.detail).font(.subheadline).foregroundStyle(FarslopeInk.muted)
            }

            if report.availableYears.contains(where: { report.value(in: $0, measure: measure) != nil }) {
                VStack(alignment: .leading, spacing: 14) {
                    Text("Year \(period)").font(.subheadline.weight(.medium)).foregroundStyle(FarslopeInk.amber)
                    Text(current.map { measure.info.unit.display($0, currency: currency) } ?? "N/A")
                        .font(.system(.title, design: .rounded, weight: .semibold))
                        .monospacedDigit().tracking(-0.7)
                        .lineLimit(1).minimumScaleFactor(0.55)
                    FarslopeYearChart(report: report, measure: measure, currency: currency, showsScale: true,
                                      selection: Binding(get: { period }, set: { inspectedYear = $0 }))
                }
                .padding(16)
                .modifier(FarslopeCard())
            }

            LazyVStack(spacing: 0) {
                ForEach(report.availableYears, id: \.self) { index in
                    if index != report.availableYears.first {
                        Divider().overlay(FarslopeInk.line).padding(.horizontal, 16)
                    }
                    HStack {
                        Text("Year \(index)").font(.subheadline)
                        Spacer(minLength: 8)
                        Text(report.value(in: index, measure: measure).map {
                            measure.info.unit.display($0, currency: currency)
                        } ?? "N/A")
                            .font(.system(.subheadline, design: .rounded, weight: .semibold)).monospacedDigit()
                    }
                    .foregroundStyle(index == period ? FarslopeInk.amber : FarslopeInk.label)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 13)
                    .background(index == period ? FarslopeInk.amber.opacity(0.07) : .clear)
                    .accessibilityElement(children: .combine)
                }
            }
            .modifier(FarslopeCard())
            .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
        }
        .modifier(FarslopeReadoutBar(title: "Metric history"))
    }
}
