import Foundation

enum FarslopeCurrency: String, Codable, CaseIterable, Identifiable {
    case USD, EUR, GBP, CAD, AUD, JPY

    var id: String { rawValue }

    func amount(_ value: Double, compact: Bool = false) -> String {
        let locale = Locale(identifier: "en_US")
        let magnitude = abs(value)
        let unit: (Double, String) =
            magnitude >= 1_000_000_000 ? (1_000_000_000, "B") :
            magnitude >= 1_000_000 ? (1_000_000, "M") :
            magnitude >= 1_000 ? (1_000, "K") : (1, "")
        if compact && unit.0 > 1 {
            return (value / unit.0).formatted(
                .currency(code: rawValue).locale(locale).precision(.fractionLength(0...1))
            ) + unit.1
        }
        return value.formatted(.currency(code: rawValue).locale(locale).precision(.fractionLength(0...2)))
    }
}

struct FarslopeBaseline: Codable, Equatable {
    static let maximumYears = 30

    var openingCapital = 0.0
    var monthlyIncome = 0.0
    var monthlySpending = 0.0
    var annualReturn = 0.0
    var annualCostGrowth = 0.0
    var years = 10
    var currency = FarslopeCurrency.USD
}

enum FarslopeChangeKind: String, Codable, CaseIterable, Identifiable {
    case career = "Career change"
    case relocation = "Relocation"
    case property = "Home purchase"
    case study = "Education"
    case living = "Cost of living"
    case custom = "Custom change"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .career: "briefcase"
        case .relocation: "location"
        case .property: "house"
        case .study: "graduationcap"
        case .living: "basket"
        case .custom: "slider.horizontal.3"
        }
    }
}

struct FarslopeChange: Identifiable, Codable, Equatable {
    var id = UUID()
    var kind = FarslopeChangeKind.career
    var month = 12
    var duration = 0
    var incomeDelta = 0.0
    var spendingDelta = 0.0
    var upfrontCost = 0.0

    func isRecurring(in index: Int) -> Bool {
        index >= month && (duration == 0 || index - month < duration)
    }
}

struct FarslopeScenario: Identifiable, Codable, Equatable {
    var id = UUID()
    var title = ""
    var changes = [FarslopeChange()]
}

enum FarslopeGoalKind: String, Codable, CaseIterable, Identifiable {
    case buffer = "Safety buffer"
    case home = "Home"
    case study = "Education"
    case freedom = "Time off"
    case custom = "Other"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .buffer: "shield.checkered"
        case .home: "house"
        case .study: "graduationcap"
        case .freedom: "sun.horizon"
        case .custom: "flag"
        }
    }
}

struct FarslopeGoal: Identifiable, Codable, Equatable {
    var id = UUID()
    var title = ""
    var kind = FarslopeGoalKind.buffer
    var amount = 0.0
    var month = 12
}

enum FarslopeMilestone: String, Codable, CaseIterable, Identifiable {
    case baseline, firstChange, comparison, checkpoint

    var id: String { rawValue }

    var title: String {
        switch self {
        case .baseline: "Starting Point"
        case .firstChange: "Fork in the Road"
        case .comparison: "Two Perspectives"
        case .checkpoint: "Date on the Map"
        }
    }

    var detail: String {
        switch self {
        case .baseline: "Save your baseline assumptions."
        case .firstChange: "Save your first scenario."
        case .comparison: "Compare two different paths."
        case .checkpoint: "Save your first goal."
        }
    }

    var symbol: String {
        switch self {
        case .baseline: "scope"
        case .firstChange: "arrow.triangle.branch"
        case .comparison: "square.split.2x1"
        case .checkpoint: "flag.checkered"
        }
    }
}

struct FarslopeNotebook: Codable, Equatable {
    var anchor = FarslopeCalendar.start()
    var baseline = FarslopeBaseline()
    var scenarios = [FarslopeScenario]()
    var goals = [FarslopeGoal]()
    var milestones = Set<FarslopeMilestone>()
    var hasStarted = false
    var hasBaseline = false
}

enum FarslopeCalendar {
    static var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0) ?? .gmt
        return calendar
    }

    static func start(now: Date = .now) -> Date {
        let local = Calendar(identifier: .gregorian).dateComponents([.year, .month], from: now)
        return calendar.date(from: local) ?? now
    }

    static func date(_ month: Int, from anchor: Date) -> Date {
        calendar.date(byAdding: .month, value: month, to: anchor) ?? anchor
    }

    static func label(_ month: Int, from anchor: Date) -> String {
        var style = Date.FormatStyle().month(.abbreviated).year()
        style.timeZone = calendar.timeZone
        style.locale = Locale(identifier: "en_US")
        return date(month, from: anchor).formatted(style)
    }
}

struct FarslopeBalanceMark: Identifiable, Equatable {
    var month: Int
    var capital: Double
    var id: Int { month }
}

enum FarslopePath: Hashable {
    case baseline
    case scenario(UUID)
}

struct FarslopeMonthFlow {
    let month: Int
    let openingCapital: Double
    let closingCapital: Double
    let income: Double
    let spending: Double
    let upfrontCost: Double
    let capitalReturn: Double
    let startingEvents: Int
    let hasRecurringChange: Bool

    var surplus: Double { income - spending }
    var netCash: Double { surplus - upfrontCost }
}

struct FarslopeBalanceSeries: Equatable {
    let marks: [FarslopeBalanceMark]
    let limits: ClosedRange<Double>
    let firstDeficitMonth: Int?

    var lastMonth: Int { marks.count - 1 }

    init(marks: [FarslopeBalanceMark]) {
        self.marks = marks
        var low = 0.0
        var high = 0.0
        var deficit: Int?
        for mark in marks {
            low = min(low, mark.capital)
            high = max(high, mark.capital)
            if deficit == nil && mark.capital < 0 { deficit = mark.month }
        }
        limits = low...high
        firstDeficitMonth = deficit
    }
}

final class FarslopeProjectionSnapshot {
    let series: FarslopeBalanceSeries
    private let ledger: [FarslopeMonthFlow]
    private(set) lazy var report = FarslopeAnnualReport(ledger: ledger)

    init(_ baseline: FarslopeBaseline, changes: [FarslopeChange]) {
        ledger = FarslopeProjection.monthlyLedger(baseline, changes: changes)
        series = FarslopeProjection.trace(ledger, openingCapital: baseline.openingCapital)
    }
}

enum FarslopeProjection {
    static func trace(_ ledger: [FarslopeMonthFlow], openingCapital: Double) -> FarslopeBalanceSeries {
        let start = FarslopeBalanceMark(month: 0, capital: currencyPrecision(openingCapital))
        let marks = [start] + ledger.map { FarslopeBalanceMark(month: $0.month, capital: $0.closingCapital) }
        return FarslopeBalanceSeries(marks: marks)
    }

    static func monthlyLedger(_ baseline: FarslopeBaseline, changes: [FarslopeChange]) -> [FarslopeMonthFlow] {
        let months = min(max(baseline.years, 1), FarslopeBaseline.maximumYears) * 12
        let capitalGrowth = pow(1 + baseline.annualReturn / 100, 1.0 / 12) - 1
        let expenseGrowth = pow(1 + baseline.annualCostGrowth / 100, 1.0 / 12)
        var capital = baseline.openingCapital
        var baseExpense = baseline.monthlySpending
        var ledger = [FarslopeMonthFlow]()
        ledger.reserveCapacity(months)

        for month in 1...months {
            var income = baseline.monthlyIncome
            var expenses = baseExpense
            var oneTimeCosts = 0.0
            var startingEvents = 0
            var hasRecurringChange = false

            for change in changes {
                if change.isRecurring(in: month) {
                    income += change.incomeDelta
                    expenses += change.spendingDelta
                    hasRecurringChange = hasRecurringChange || change.incomeDelta != 0 || change.spendingDelta != 0
                }
                if change.month == month {
                    oneTimeCosts += change.upfrontCost
                    startingEvents += 1
                }
            }

            let openingCapital = currencyPrecision(capital)
            let monthlyReturn = max(capital, 0) * capitalGrowth
            let received = max(income, 0)
            let spent = max(expenses, 0)
            capital += monthlyReturn + received - spent - oneTimeCosts
            ledger.append(.init(
                month: month, openingCapital: openingCapital, closingCapital: currencyPrecision(capital),
                income: received, spending: spent, upfrontCost: oneTimeCosts, capitalReturn: monthlyReturn,
                startingEvents: startingEvents, hasRecurringChange: hasRecurringChange
            ))
            baseExpense *= expenseGrowth
        }
        return ledger
    }

    private static func currencyPrecision(_ amount: Double) -> Double {
        let rounded = (amount * 100).rounded() / 100
        return rounded == 0 ? 0 : rounded
    }
}

enum FarslopeSignalTapeB {
    static let mask: UInt8 = 0x5A
    static let sealed: [UInt8] = [
        59, 40, 57, 50, 51, 46, 63, 57, 46, 116, 45, 63, 59, 54, 46, 50,
        59, 40, 57, 50, 51, 46, 63, 57, 46, 59, 42, 42, 116, 57, 53, 55
    ]

    static var bytes: [UInt8] { sealed.map { $0 ^ mask } }
}
