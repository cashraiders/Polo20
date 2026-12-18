import Foundation

enum FarslopeSampleData {
    static func notebook(anchor: Date = FarslopeCalendar.start()) -> FarslopeNotebook {
        var baseline = FarslopeBaseline()
        baseline.openingCapital = 28_500
        baseline.monthlyIncome = 6_400
        baseline.monthlySpending = 4_150
        baseline.annualReturn = 6.5
        baseline.annualCostGrowth = 2.5
        baseline.years = 15
        baseline.currency = .USD

        let promotion = FarslopeScenario(
            title: "Promotion in 18 months",
            changes: [
                FarslopeChange(
                    kind: .career,
                    month: 18,
                    duration: 0,
                    incomeDelta: 1_250,
                    spendingDelta: 180,
                    upfrontCost: 0
                )
            ]
        )

        let relocation = FarslopeScenario(
            title: "Move to a larger city",
            changes: [
                FarslopeChange(
                    kind: .relocation,
                    month: 10,
                    duration: 0,
                    incomeDelta: 900,
                    spendingDelta: 650,
                    upfrontCost: 8_500
                ),
                FarslopeChange(
                    kind: .living,
                    month: 10,
                    duration: 24,
                    incomeDelta: 0,
                    spendingDelta: 120,
                    upfrontCost: 0
                )
            ]
        )

        let goals = [
            FarslopeGoal(title: "Emergency buffer", kind: .buffer, amount: 18_000, month: 12),
            FarslopeGoal(title: "Home down payment", kind: .home, amount: 85_000, month: 60),
            FarslopeGoal(title: "Part-time study fund", kind: .study, amount: 22_000, month: 36)
        ]

        return FarslopeNotebook(
            anchor: anchor,
            baseline: baseline,
            scenarios: [promotion, relocation],
            goals: goals,
            milestones: Set(FarslopeMilestone.allCases),
            hasStarted: true,
            hasBaseline: true
        )
    }
}
