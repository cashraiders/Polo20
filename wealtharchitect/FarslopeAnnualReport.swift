import Foundation

enum FarslopeReportGroup: String, CaseIterable, Identifiable {
    case capital = "Capital", cashFlow = "Cash flow", resilience = "Resilience", events = "Scenario events"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .capital: "chart.line.uptrend.xyaxis"
        case .cashFlow: "arrow.left.arrow.right"
        case .resilience: "shield"
        case .events: "arrow.triangle.branch"
        }
    }
}

enum FarslopeReportUnit {
    case money, percent, count, months

    func display(_ value: Double, currency: FarslopeCurrency) -> String {
        let locale = Locale(identifier: "en_US")
        switch self {
        case .money: return currency.amount(value)
        case .percent:
            return (value / 100).formatted(.percent.locale(locale).precision(.fractionLength(0...2)))
        case .count:
            return value.formatted(.number.locale(locale).precision(.fractionLength(0)))
        case .months:
            return value.formatted(.number.locale(locale).precision(.fractionLength(0...1))) + " mo"
        }
    }

    func csv(_ value: Double) -> String {
        let decimals = self == .count ? 0 : 2
        return value.formatted(
            .number.locale(Locale(identifier: "en_US_POSIX"))
                .grouping(.never).precision(.fractionLength(decimals))
        )
    }
}

struct FarslopeReportMeasureInfo {
    let title: String
    let group: FarslopeReportGroup
    let detail: String
    var unit: FarslopeReportUnit = .money
}

enum FarslopeAnnualMeasure: String, CaseIterable, Identifiable {
    case openingCapital
    case closingCapital
    case capitalChange
    case peakCapital
    case lowestCapital
    case averageCapital
    case capitalReturn
    case balanceGrowthPercent
    case totalIncome
    case totalSpending
    case oneTimeCosts
    case totalOutflows
    case largestMonthlyOutflow
    case recurringSurplus
    case netCashMovement
    case averageMonthlyIncome
    case averageMonthlySpending
    case averageMonthlySurplus
    case highestMonthlySurplus
    case lowestMonthlySurplus
    case recurringSavingsPercent
    case spendingCoverageMonths
    case negativeBalanceMonths
    case surplusMonths
    case shortfallMonths
    case netOutflowMonths
    case eventsStarting
    case monthsWithRecurringChanges

    var id: String { rawValue }

    var info: FarslopeReportMeasureInfo {
        switch self {
        case .openingCapital: .init(title: "Opening capital", group: .capital, detail: "Capital at the start of the first month in the period.")
        case .closingCapital: .init(title: "Closing capital", group: .capital, detail: "Capital at the end of the last month in the period.")
        case .capitalChange: .init(title: "Capital change", group: .capital, detail: "Closing capital minus opening capital.")
        case .peakCapital: .init(title: "Highest month-end capital", group: .capital, detail: "The highest of the 12 month-end balances.")
        case .lowestCapital: .init(title: "Lowest month-end capital", group: .capital, detail: "The lowest of the 12 month-end balances.")
        case .averageCapital: .init(title: "Average month-end capital", group: .capital, detail: "The mean of the 12 month-end balances.")
        case .capitalReturn: .init(title: "Return contribution", group: .capital, detail: "Total gains or losses from the assumed return on positive capital.")
        case .balanceGrowthPercent: .init(title: "Capital growth rate", group: .capital, detail: "Capital change divided by opening capital. Available when opening capital is positive.", unit: .percent)
        case .totalIncome: .init(title: "Take-home income", group: .cashFlow, detail: "Total modeled take-home income after recurring scenario changes.")
        case .totalSpending: .init(title: "Recurring spending", group: .cashFlow, detail: "Total spending from your baseline and recurring scenario costs.")
        case .oneTimeCosts: .init(title: "One-time costs", group: .cashFlow, detail: "Total one-time costs scheduled by scenario events in this year.")
        case .totalOutflows: .init(title: "Total cash outflows", group: .cashFlow, detail: "Recurring spending plus one-time costs.")
        case .largestMonthlyOutflow: .init(title: "Largest monthly outflow", group: .cashFlow, detail: "The highest combined recurring spending and one-time costs in a single month.")
        case .recurringSurplus: .init(title: "Recurring surplus", group: .cashFlow, detail: "Take-home income minus recurring spending across the year.")
        case .netCashMovement: .init(title: "Net cash movement", group: .cashFlow, detail: "Income minus recurring spending and one-time costs, before capital returns.")
        case .averageMonthlyIncome: .init(title: "Average monthly income", group: .cashFlow, detail: "Total take-home income divided by the 12 months in the period.")
        case .averageMonthlySpending: .init(title: "Average monthly spending", group: .cashFlow, detail: "Total recurring spending divided by the 12 months in the period.")
        case .averageMonthlySurplus: .init(title: "Average monthly surplus", group: .cashFlow, detail: "Recurring surplus divided by the 12 months in the period.")
        case .highestMonthlySurplus: .init(title: "Strongest monthly surplus", group: .cashFlow, detail: "The highest single-month income minus recurring spending.")
        case .lowestMonthlySurplus: .init(title: "Weakest monthly surplus", group: .cashFlow, detail: "The lowest single-month income minus recurring spending.")
        case .recurringSavingsPercent: .init(title: "Recurring savings rate", group: .resilience, detail: "Recurring surplus divided by take-home income. Available when income is positive.", unit: .percent)
        case .spendingCoverageMonths: .init(title: "Spending coverage", group: .resilience, detail: "Positive closing capital divided by average monthly recurring spending. Available when recurring spending is positive.", unit: .months)
        case .negativeBalanceMonths: .init(title: "Months ending in deficit", group: .resilience, detail: "The number of months that close with capital below zero.", unit: .count)
        case .surplusMonths: .init(title: "Months with recurring surplus", group: .resilience, detail: "Months where take-home income exceeds recurring spending.", unit: .count)
        case .shortfallMonths: .init(title: "Months with recurring shortfall", group: .resilience, detail: "Months where recurring spending exceeds take-home income.", unit: .count)
        case .netOutflowMonths: .init(title: "Months with net cash outflow", group: .resilience, detail: "Months where recurring spending and one-time costs together exceed income.", unit: .count)
        case .eventsStarting: .init(title: "Events starting this year", group: .events, detail: "The number of scenario events that start within this year.", unit: .count)
        case .monthsWithRecurringChanges: .init(title: "Months with recurring changes", group: .events, detail: "Months with at least one scheduled recurring change to income or spending.", unit: .count)
        }
    }
}

struct FarslopeYearSummary {
    let openingCapital: Double?
    let closingCapital: Double?
    let capitalChange: Double?
    let peakCapital: Double?
    let lowestCapital: Double?
    let averageCapital: Double?
    let capitalReturn: Double?
    let balanceGrowthPercent: Double?
    let totalIncome: Double?
    let totalSpending: Double?
    let oneTimeCosts: Double?
    let totalOutflows: Double?
    let largestMonthlyOutflow: Double?
    let recurringSurplus: Double?
    let netCashMovement: Double?
    let averageMonthlyIncome: Double?
    let averageMonthlySpending: Double?
    let averageMonthlySurplus: Double?
    let highestMonthlySurplus: Double?
    let lowestMonthlySurplus: Double?
    let recurringSavingsPercent: Double?
    let spendingCoverageMonths: Double?
    let negativeBalanceMonths: Double?
    let surplusMonths: Double?
    let shortfallMonths: Double?
    let netOutflowMonths: Double?
    let eventsStarting: Double?
    let monthsWithRecurringChanges: Double?

    init(_ months: ArraySlice<FarslopeMonthFlow>) {
        let count = Double(months.count)
        let opening = months.first?.openingCapital ?? 0
        let closing = months.last?.closingCapital ?? 0
        let income = months.reduce(0) { $0 + $1.income }
        let spending = months.reduce(0) { $0 + $1.spending }
        let upfront = months.reduce(0) { $0 + $1.upfrontCost }
        let surplus = income - spending
        let balances = months.map(\.closingCapital)
        let monthlySurpluses = months.map(\.surplus)
        let averageSpending = spending / count

        openingCapital = opening
        closingCapital = closing
        capitalChange = closing - opening
        peakCapital = balances.max()
        lowestCapital = balances.min()
        averageCapital = balances.reduce(0, +) / count
        capitalReturn = months.reduce(0) { $0 + $1.capitalReturn }
        balanceGrowthPercent = opening > 0 ? (closing - opening) / opening * 100 : nil
        totalIncome = income
        totalSpending = spending
        oneTimeCosts = upfront
        totalOutflows = spending + upfront
        largestMonthlyOutflow = months.map { $0.spending + $0.upfrontCost }.max()
        recurringSurplus = surplus
        netCashMovement = surplus - upfront
        averageMonthlyIncome = income / count
        averageMonthlySpending = averageSpending
        averageMonthlySurplus = surplus / count
        highestMonthlySurplus = monthlySurpluses.max()
        lowestMonthlySurplus = monthlySurpluses.min()
        recurringSavingsPercent = income > 0 ? surplus / income * 100 : nil
        spendingCoverageMonths = averageSpending > 0 ? max(closing, 0) / averageSpending : nil
        negativeBalanceMonths = Double(balances.count { $0 < 0 })
        surplusMonths = Double(monthlySurpluses.count { ($0 * 100).rounded() > 0 })
        shortfallMonths = Double(monthlySurpluses.count { ($0 * 100).rounded() < 0 })
        netOutflowMonths = Double(months.count { ($0.netCash * 100).rounded() < 0 })
        eventsStarting = Double(months.reduce(0) { $0 + $1.startingEvents })
        monthsWithRecurringChanges = Double(months.count { $0.hasRecurringChange })
    }
}

struct FarslopeAnnualReport {
    private let summaries: [FarslopeYearSummary]

    var availableYears: Range<Int> { 1..<(summaries.count + 1) }

    init(ledger: [FarslopeMonthFlow]) {
        summaries = (0..<(ledger.count / 12)).map { year in
            let first = year * 12
            return FarslopeYearSummary(ledger[first..<(first + 12)])
        }
    }

    func value(in year: Int, measure: FarslopeAnnualMeasure) -> Double? {
        guard availableYears.contains(year) else { return nil }
        return FarslopeAnnualSections.calculate(year: year, measure: measure, report: self)
    }

    func summaryValue(in year: Int, at key: KeyPath<FarslopeYearSummary, Double?>) -> Double? {
        guard availableYears.contains(year) else { return nil }
        let value = summaries[year - 1][keyPath: key]
        return value == 0 ? 0 : value
    }

    func csv(path: String, currency: FarslopeCurrency, anchor: Date) -> String {
        let measures = FarslopeAnnualMeasure.allCases
        let header = ["path", "currency", "projection_year", "first_month", "last_month"] + measures.map(\.rawValue)
        var rows = [header.joined(separator: ",")]
        let protectedPath = csvText(path)
        for year in availableYears {
            let months = ((year - 1) * 12 + 1)...(year * 12)
            let identifiers = [protectedPath, currency.rawValue, String(year),
                               csvMonth(months.lowerBound, anchor: anchor), csvMonth(months.upperBound, anchor: anchor)]
            let figures = measures.map { metric in
                value(in: year, measure: metric).map { metric.info.unit.csv($0) } ?? ""
            }
            rows.append((identifiers + figures).joined(separator: ","))
        }
        return rows.joined(separator: "\r\n") + "\r\n"
    }

    private func csvText(_ text: String) -> String {
        let first = text.trimmingCharacters(in: .whitespacesAndNewlines).first
        let prefix = first.map { "=+-@".contains($0) } == true ? "'" : ""
        return "\"" + prefix + text.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }

    private func csvMonth(_ month: Int, anchor: Date) -> String {
        let date = FarslopeCalendar.date(month, from: anchor)
        let fields = FarslopeCalendar.calendar.dateComponents([.year, .month], from: date)
        return String(format: "%04d-%02d", fields.year ?? 0, fields.month ?? 0)
    }
}
