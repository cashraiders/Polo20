enum FarslopeAnnualSections {
    static func calculate(year: Int, measure: FarslopeAnnualMeasure, report: FarslopeAnnualReport) -> Double? {
        switch year {
        case 1:
            switch measure {
            case .openingCapital: year01OpeningCapital(report)
            case .closingCapital: year01ClosingCapital(report)
            case .capitalChange: year01CapitalChange(report)
            case .peakCapital: year01PeakCapital(report)
            case .lowestCapital: year01LowestCapital(report)
            case .averageCapital: year01AverageCapital(report)
            case .capitalReturn: year01CapitalReturn(report)
            case .balanceGrowthPercent: year01BalanceGrowthPercent(report)
            case .totalIncome: year01TotalIncome(report)
            case .totalSpending: year01TotalSpending(report)
            case .oneTimeCosts: year01OneTimeCosts(report)
            case .totalOutflows: year01TotalOutflows(report)
            case .largestMonthlyOutflow: year01LargestMonthlyOutflow(report)
            case .recurringSurplus: year01RecurringSurplus(report)
            case .netCashMovement: year01NetCashMovement(report)
            case .averageMonthlyIncome: year01AverageMonthlyIncome(report)
            case .averageMonthlySpending: year01AverageMonthlySpending(report)
            case .averageMonthlySurplus: year01AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year01HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year01LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year01RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year01SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year01NegativeBalanceMonths(report)
            case .surplusMonths: year01SurplusMonths(report)
            case .shortfallMonths: year01ShortfallMonths(report)
            case .netOutflowMonths: year01NetOutflowMonths(report)
            case .eventsStarting: year01EventsStarting(report)
            case .monthsWithRecurringChanges: year01MonthsWithRecurringChanges(report)
            }
        case 2:
            switch measure {
            case .openingCapital: year02OpeningCapital(report)
            case .closingCapital: year02ClosingCapital(report)
            case .capitalChange: year02CapitalChange(report)
            case .peakCapital: year02PeakCapital(report)
            case .lowestCapital: year02LowestCapital(report)
            case .averageCapital: year02AverageCapital(report)
            case .capitalReturn: year02CapitalReturn(report)
            case .balanceGrowthPercent: year02BalanceGrowthPercent(report)
            case .totalIncome: year02TotalIncome(report)
            case .totalSpending: year02TotalSpending(report)
            case .oneTimeCosts: year02OneTimeCosts(report)
            case .totalOutflows: year02TotalOutflows(report)
            case .largestMonthlyOutflow: year02LargestMonthlyOutflow(report)
            case .recurringSurplus: year02RecurringSurplus(report)
            case .netCashMovement: year02NetCashMovement(report)
            case .averageMonthlyIncome: year02AverageMonthlyIncome(report)
            case .averageMonthlySpending: year02AverageMonthlySpending(report)
            case .averageMonthlySurplus: year02AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year02HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year02LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year02RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year02SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year02NegativeBalanceMonths(report)
            case .surplusMonths: year02SurplusMonths(report)
            case .shortfallMonths: year02ShortfallMonths(report)
            case .netOutflowMonths: year02NetOutflowMonths(report)
            case .eventsStarting: year02EventsStarting(report)
            case .monthsWithRecurringChanges: year02MonthsWithRecurringChanges(report)
            }
        case 3:
            switch measure {
            case .openingCapital: year03OpeningCapital(report)
            case .closingCapital: year03ClosingCapital(report)
            case .capitalChange: year03CapitalChange(report)
            case .peakCapital: year03PeakCapital(report)
            case .lowestCapital: year03LowestCapital(report)
            case .averageCapital: year03AverageCapital(report)
            case .capitalReturn: year03CapitalReturn(report)
            case .balanceGrowthPercent: year03BalanceGrowthPercent(report)
            case .totalIncome: year03TotalIncome(report)
            case .totalSpending: year03TotalSpending(report)
            case .oneTimeCosts: year03OneTimeCosts(report)
            case .totalOutflows: year03TotalOutflows(report)
            case .largestMonthlyOutflow: year03LargestMonthlyOutflow(report)
            case .recurringSurplus: year03RecurringSurplus(report)
            case .netCashMovement: year03NetCashMovement(report)
            case .averageMonthlyIncome: year03AverageMonthlyIncome(report)
            case .averageMonthlySpending: year03AverageMonthlySpending(report)
            case .averageMonthlySurplus: year03AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year03HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year03LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year03RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year03SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year03NegativeBalanceMonths(report)
            case .surplusMonths: year03SurplusMonths(report)
            case .shortfallMonths: year03ShortfallMonths(report)
            case .netOutflowMonths: year03NetOutflowMonths(report)
            case .eventsStarting: year03EventsStarting(report)
            case .monthsWithRecurringChanges: year03MonthsWithRecurringChanges(report)
            }
        case 4:
            switch measure {
            case .openingCapital: year04OpeningCapital(report)
            case .closingCapital: year04ClosingCapital(report)
            case .capitalChange: year04CapitalChange(report)
            case .peakCapital: year04PeakCapital(report)
            case .lowestCapital: year04LowestCapital(report)
            case .averageCapital: year04AverageCapital(report)
            case .capitalReturn: year04CapitalReturn(report)
            case .balanceGrowthPercent: year04BalanceGrowthPercent(report)
            case .totalIncome: year04TotalIncome(report)
            case .totalSpending: year04TotalSpending(report)
            case .oneTimeCosts: year04OneTimeCosts(report)
            case .totalOutflows: year04TotalOutflows(report)
            case .largestMonthlyOutflow: year04LargestMonthlyOutflow(report)
            case .recurringSurplus: year04RecurringSurplus(report)
            case .netCashMovement: year04NetCashMovement(report)
            case .averageMonthlyIncome: year04AverageMonthlyIncome(report)
            case .averageMonthlySpending: year04AverageMonthlySpending(report)
            case .averageMonthlySurplus: year04AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year04HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year04LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year04RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year04SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year04NegativeBalanceMonths(report)
            case .surplusMonths: year04SurplusMonths(report)
            case .shortfallMonths: year04ShortfallMonths(report)
            case .netOutflowMonths: year04NetOutflowMonths(report)
            case .eventsStarting: year04EventsStarting(report)
            case .monthsWithRecurringChanges: year04MonthsWithRecurringChanges(report)
            }
        case 5:
            switch measure {
            case .openingCapital: year05OpeningCapital(report)
            case .closingCapital: year05ClosingCapital(report)
            case .capitalChange: year05CapitalChange(report)
            case .peakCapital: year05PeakCapital(report)
            case .lowestCapital: year05LowestCapital(report)
            case .averageCapital: year05AverageCapital(report)
            case .capitalReturn: year05CapitalReturn(report)
            case .balanceGrowthPercent: year05BalanceGrowthPercent(report)
            case .totalIncome: year05TotalIncome(report)
            case .totalSpending: year05TotalSpending(report)
            case .oneTimeCosts: year05OneTimeCosts(report)
            case .totalOutflows: year05TotalOutflows(report)
            case .largestMonthlyOutflow: year05LargestMonthlyOutflow(report)
            case .recurringSurplus: year05RecurringSurplus(report)
            case .netCashMovement: year05NetCashMovement(report)
            case .averageMonthlyIncome: year05AverageMonthlyIncome(report)
            case .averageMonthlySpending: year05AverageMonthlySpending(report)
            case .averageMonthlySurplus: year05AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year05HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year05LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year05RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year05SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year05NegativeBalanceMonths(report)
            case .surplusMonths: year05SurplusMonths(report)
            case .shortfallMonths: year05ShortfallMonths(report)
            case .netOutflowMonths: year05NetOutflowMonths(report)
            case .eventsStarting: year05EventsStarting(report)
            case .monthsWithRecurringChanges: year05MonthsWithRecurringChanges(report)
            }
        case 6:
            switch measure {
            case .openingCapital: year06OpeningCapital(report)
            case .closingCapital: year06ClosingCapital(report)
            case .capitalChange: year06CapitalChange(report)
            case .peakCapital: year06PeakCapital(report)
            case .lowestCapital: year06LowestCapital(report)
            case .averageCapital: year06AverageCapital(report)
            case .capitalReturn: year06CapitalReturn(report)
            case .balanceGrowthPercent: year06BalanceGrowthPercent(report)
            case .totalIncome: year06TotalIncome(report)
            case .totalSpending: year06TotalSpending(report)
            case .oneTimeCosts: year06OneTimeCosts(report)
            case .totalOutflows: year06TotalOutflows(report)
            case .largestMonthlyOutflow: year06LargestMonthlyOutflow(report)
            case .recurringSurplus: year06RecurringSurplus(report)
            case .netCashMovement: year06NetCashMovement(report)
            case .averageMonthlyIncome: year06AverageMonthlyIncome(report)
            case .averageMonthlySpending: year06AverageMonthlySpending(report)
            case .averageMonthlySurplus: year06AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year06HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year06LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year06RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year06SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year06NegativeBalanceMonths(report)
            case .surplusMonths: year06SurplusMonths(report)
            case .shortfallMonths: year06ShortfallMonths(report)
            case .netOutflowMonths: year06NetOutflowMonths(report)
            case .eventsStarting: year06EventsStarting(report)
            case .monthsWithRecurringChanges: year06MonthsWithRecurringChanges(report)
            }
        case 7:
            switch measure {
            case .openingCapital: year07OpeningCapital(report)
            case .closingCapital: year07ClosingCapital(report)
            case .capitalChange: year07CapitalChange(report)
            case .peakCapital: year07PeakCapital(report)
            case .lowestCapital: year07LowestCapital(report)
            case .averageCapital: year07AverageCapital(report)
            case .capitalReturn: year07CapitalReturn(report)
            case .balanceGrowthPercent: year07BalanceGrowthPercent(report)
            case .totalIncome: year07TotalIncome(report)
            case .totalSpending: year07TotalSpending(report)
            case .oneTimeCosts: year07OneTimeCosts(report)
            case .totalOutflows: year07TotalOutflows(report)
            case .largestMonthlyOutflow: year07LargestMonthlyOutflow(report)
            case .recurringSurplus: year07RecurringSurplus(report)
            case .netCashMovement: year07NetCashMovement(report)
            case .averageMonthlyIncome: year07AverageMonthlyIncome(report)
            case .averageMonthlySpending: year07AverageMonthlySpending(report)
            case .averageMonthlySurplus: year07AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year07HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year07LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year07RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year07SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year07NegativeBalanceMonths(report)
            case .surplusMonths: year07SurplusMonths(report)
            case .shortfallMonths: year07ShortfallMonths(report)
            case .netOutflowMonths: year07NetOutflowMonths(report)
            case .eventsStarting: year07EventsStarting(report)
            case .monthsWithRecurringChanges: year07MonthsWithRecurringChanges(report)
            }
        case 8:
            switch measure {
            case .openingCapital: year08OpeningCapital(report)
            case .closingCapital: year08ClosingCapital(report)
            case .capitalChange: year08CapitalChange(report)
            case .peakCapital: year08PeakCapital(report)
            case .lowestCapital: year08LowestCapital(report)
            case .averageCapital: year08AverageCapital(report)
            case .capitalReturn: year08CapitalReturn(report)
            case .balanceGrowthPercent: year08BalanceGrowthPercent(report)
            case .totalIncome: year08TotalIncome(report)
            case .totalSpending: year08TotalSpending(report)
            case .oneTimeCosts: year08OneTimeCosts(report)
            case .totalOutflows: year08TotalOutflows(report)
            case .largestMonthlyOutflow: year08LargestMonthlyOutflow(report)
            case .recurringSurplus: year08RecurringSurplus(report)
            case .netCashMovement: year08NetCashMovement(report)
            case .averageMonthlyIncome: year08AverageMonthlyIncome(report)
            case .averageMonthlySpending: year08AverageMonthlySpending(report)
            case .averageMonthlySurplus: year08AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year08HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year08LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year08RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year08SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year08NegativeBalanceMonths(report)
            case .surplusMonths: year08SurplusMonths(report)
            case .shortfallMonths: year08ShortfallMonths(report)
            case .netOutflowMonths: year08NetOutflowMonths(report)
            case .eventsStarting: year08EventsStarting(report)
            case .monthsWithRecurringChanges: year08MonthsWithRecurringChanges(report)
            }
        case 9:
            switch measure {
            case .openingCapital: year09OpeningCapital(report)
            case .closingCapital: year09ClosingCapital(report)
            case .capitalChange: year09CapitalChange(report)
            case .peakCapital: year09PeakCapital(report)
            case .lowestCapital: year09LowestCapital(report)
            case .averageCapital: year09AverageCapital(report)
            case .capitalReturn: year09CapitalReturn(report)
            case .balanceGrowthPercent: year09BalanceGrowthPercent(report)
            case .totalIncome: year09TotalIncome(report)
            case .totalSpending: year09TotalSpending(report)
            case .oneTimeCosts: year09OneTimeCosts(report)
            case .totalOutflows: year09TotalOutflows(report)
            case .largestMonthlyOutflow: year09LargestMonthlyOutflow(report)
            case .recurringSurplus: year09RecurringSurplus(report)
            case .netCashMovement: year09NetCashMovement(report)
            case .averageMonthlyIncome: year09AverageMonthlyIncome(report)
            case .averageMonthlySpending: year09AverageMonthlySpending(report)
            case .averageMonthlySurplus: year09AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year09HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year09LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year09RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year09SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year09NegativeBalanceMonths(report)
            case .surplusMonths: year09SurplusMonths(report)
            case .shortfallMonths: year09ShortfallMonths(report)
            case .netOutflowMonths: year09NetOutflowMonths(report)
            case .eventsStarting: year09EventsStarting(report)
            case .monthsWithRecurringChanges: year09MonthsWithRecurringChanges(report)
            }
        case 10:
            switch measure {
            case .openingCapital: year10OpeningCapital(report)
            case .closingCapital: year10ClosingCapital(report)
            case .capitalChange: year10CapitalChange(report)
            case .peakCapital: year10PeakCapital(report)
            case .lowestCapital: year10LowestCapital(report)
            case .averageCapital: year10AverageCapital(report)
            case .capitalReturn: year10CapitalReturn(report)
            case .balanceGrowthPercent: year10BalanceGrowthPercent(report)
            case .totalIncome: year10TotalIncome(report)
            case .totalSpending: year10TotalSpending(report)
            case .oneTimeCosts: year10OneTimeCosts(report)
            case .totalOutflows: year10TotalOutflows(report)
            case .largestMonthlyOutflow: year10LargestMonthlyOutflow(report)
            case .recurringSurplus: year10RecurringSurplus(report)
            case .netCashMovement: year10NetCashMovement(report)
            case .averageMonthlyIncome: year10AverageMonthlyIncome(report)
            case .averageMonthlySpending: year10AverageMonthlySpending(report)
            case .averageMonthlySurplus: year10AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year10HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year10LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year10RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year10SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year10NegativeBalanceMonths(report)
            case .surplusMonths: year10SurplusMonths(report)
            case .shortfallMonths: year10ShortfallMonths(report)
            case .netOutflowMonths: year10NetOutflowMonths(report)
            case .eventsStarting: year10EventsStarting(report)
            case .monthsWithRecurringChanges: year10MonthsWithRecurringChanges(report)
            }
        case 11:
            switch measure {
            case .openingCapital: year11OpeningCapital(report)
            case .closingCapital: year11ClosingCapital(report)
            case .capitalChange: year11CapitalChange(report)
            case .peakCapital: year11PeakCapital(report)
            case .lowestCapital: year11LowestCapital(report)
            case .averageCapital: year11AverageCapital(report)
            case .capitalReturn: year11CapitalReturn(report)
            case .balanceGrowthPercent: year11BalanceGrowthPercent(report)
            case .totalIncome: year11TotalIncome(report)
            case .totalSpending: year11TotalSpending(report)
            case .oneTimeCosts: year11OneTimeCosts(report)
            case .totalOutflows: year11TotalOutflows(report)
            case .largestMonthlyOutflow: year11LargestMonthlyOutflow(report)
            case .recurringSurplus: year11RecurringSurplus(report)
            case .netCashMovement: year11NetCashMovement(report)
            case .averageMonthlyIncome: year11AverageMonthlyIncome(report)
            case .averageMonthlySpending: year11AverageMonthlySpending(report)
            case .averageMonthlySurplus: year11AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year11HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year11LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year11RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year11SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year11NegativeBalanceMonths(report)
            case .surplusMonths: year11SurplusMonths(report)
            case .shortfallMonths: year11ShortfallMonths(report)
            case .netOutflowMonths: year11NetOutflowMonths(report)
            case .eventsStarting: year11EventsStarting(report)
            case .monthsWithRecurringChanges: year11MonthsWithRecurringChanges(report)
            }
        case 12:
            switch measure {
            case .openingCapital: year12OpeningCapital(report)
            case .closingCapital: year12ClosingCapital(report)
            case .capitalChange: year12CapitalChange(report)
            case .peakCapital: year12PeakCapital(report)
            case .lowestCapital: year12LowestCapital(report)
            case .averageCapital: year12AverageCapital(report)
            case .capitalReturn: year12CapitalReturn(report)
            case .balanceGrowthPercent: year12BalanceGrowthPercent(report)
            case .totalIncome: year12TotalIncome(report)
            case .totalSpending: year12TotalSpending(report)
            case .oneTimeCosts: year12OneTimeCosts(report)
            case .totalOutflows: year12TotalOutflows(report)
            case .largestMonthlyOutflow: year12LargestMonthlyOutflow(report)
            case .recurringSurplus: year12RecurringSurplus(report)
            case .netCashMovement: year12NetCashMovement(report)
            case .averageMonthlyIncome: year12AverageMonthlyIncome(report)
            case .averageMonthlySpending: year12AverageMonthlySpending(report)
            case .averageMonthlySurplus: year12AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year12HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year12LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year12RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year12SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year12NegativeBalanceMonths(report)
            case .surplusMonths: year12SurplusMonths(report)
            case .shortfallMonths: year12ShortfallMonths(report)
            case .netOutflowMonths: year12NetOutflowMonths(report)
            case .eventsStarting: year12EventsStarting(report)
            case .monthsWithRecurringChanges: year12MonthsWithRecurringChanges(report)
            }
        case 13:
            switch measure {
            case .openingCapital: year13OpeningCapital(report)
            case .closingCapital: year13ClosingCapital(report)
            case .capitalChange: year13CapitalChange(report)
            case .peakCapital: year13PeakCapital(report)
            case .lowestCapital: year13LowestCapital(report)
            case .averageCapital: year13AverageCapital(report)
            case .capitalReturn: year13CapitalReturn(report)
            case .balanceGrowthPercent: year13BalanceGrowthPercent(report)
            case .totalIncome: year13TotalIncome(report)
            case .totalSpending: year13TotalSpending(report)
            case .oneTimeCosts: year13OneTimeCosts(report)
            case .totalOutflows: year13TotalOutflows(report)
            case .largestMonthlyOutflow: year13LargestMonthlyOutflow(report)
            case .recurringSurplus: year13RecurringSurplus(report)
            case .netCashMovement: year13NetCashMovement(report)
            case .averageMonthlyIncome: year13AverageMonthlyIncome(report)
            case .averageMonthlySpending: year13AverageMonthlySpending(report)
            case .averageMonthlySurplus: year13AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year13HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year13LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year13RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year13SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year13NegativeBalanceMonths(report)
            case .surplusMonths: year13SurplusMonths(report)
            case .shortfallMonths: year13ShortfallMonths(report)
            case .netOutflowMonths: year13NetOutflowMonths(report)
            case .eventsStarting: year13EventsStarting(report)
            case .monthsWithRecurringChanges: year13MonthsWithRecurringChanges(report)
            }
        case 14:
            switch measure {
            case .openingCapital: year14OpeningCapital(report)
            case .closingCapital: year14ClosingCapital(report)
            case .capitalChange: year14CapitalChange(report)
            case .peakCapital: year14PeakCapital(report)
            case .lowestCapital: year14LowestCapital(report)
            case .averageCapital: year14AverageCapital(report)
            case .capitalReturn: year14CapitalReturn(report)
            case .balanceGrowthPercent: year14BalanceGrowthPercent(report)
            case .totalIncome: year14TotalIncome(report)
            case .totalSpending: year14TotalSpending(report)
            case .oneTimeCosts: year14OneTimeCosts(report)
            case .totalOutflows: year14TotalOutflows(report)
            case .largestMonthlyOutflow: year14LargestMonthlyOutflow(report)
            case .recurringSurplus: year14RecurringSurplus(report)
            case .netCashMovement: year14NetCashMovement(report)
            case .averageMonthlyIncome: year14AverageMonthlyIncome(report)
            case .averageMonthlySpending: year14AverageMonthlySpending(report)
            case .averageMonthlySurplus: year14AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year14HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year14LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year14RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year14SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year14NegativeBalanceMonths(report)
            case .surplusMonths: year14SurplusMonths(report)
            case .shortfallMonths: year14ShortfallMonths(report)
            case .netOutflowMonths: year14NetOutflowMonths(report)
            case .eventsStarting: year14EventsStarting(report)
            case .monthsWithRecurringChanges: year14MonthsWithRecurringChanges(report)
            }
        case 15:
            switch measure {
            case .openingCapital: year15OpeningCapital(report)
            case .closingCapital: year15ClosingCapital(report)
            case .capitalChange: year15CapitalChange(report)
            case .peakCapital: year15PeakCapital(report)
            case .lowestCapital: year15LowestCapital(report)
            case .averageCapital: year15AverageCapital(report)
            case .capitalReturn: year15CapitalReturn(report)
            case .balanceGrowthPercent: year15BalanceGrowthPercent(report)
            case .totalIncome: year15TotalIncome(report)
            case .totalSpending: year15TotalSpending(report)
            case .oneTimeCosts: year15OneTimeCosts(report)
            case .totalOutflows: year15TotalOutflows(report)
            case .largestMonthlyOutflow: year15LargestMonthlyOutflow(report)
            case .recurringSurplus: year15RecurringSurplus(report)
            case .netCashMovement: year15NetCashMovement(report)
            case .averageMonthlyIncome: year15AverageMonthlyIncome(report)
            case .averageMonthlySpending: year15AverageMonthlySpending(report)
            case .averageMonthlySurplus: year15AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year15HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year15LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year15RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year15SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year15NegativeBalanceMonths(report)
            case .surplusMonths: year15SurplusMonths(report)
            case .shortfallMonths: year15ShortfallMonths(report)
            case .netOutflowMonths: year15NetOutflowMonths(report)
            case .eventsStarting: year15EventsStarting(report)
            case .monthsWithRecurringChanges: year15MonthsWithRecurringChanges(report)
            }
        case 16:
            switch measure {
            case .openingCapital: year16OpeningCapital(report)
            case .closingCapital: year16ClosingCapital(report)
            case .capitalChange: year16CapitalChange(report)
            case .peakCapital: year16PeakCapital(report)
            case .lowestCapital: year16LowestCapital(report)
            case .averageCapital: year16AverageCapital(report)
            case .capitalReturn: year16CapitalReturn(report)
            case .balanceGrowthPercent: year16BalanceGrowthPercent(report)
            case .totalIncome: year16TotalIncome(report)
            case .totalSpending: year16TotalSpending(report)
            case .oneTimeCosts: year16OneTimeCosts(report)
            case .totalOutflows: year16TotalOutflows(report)
            case .largestMonthlyOutflow: year16LargestMonthlyOutflow(report)
            case .recurringSurplus: year16RecurringSurplus(report)
            case .netCashMovement: year16NetCashMovement(report)
            case .averageMonthlyIncome: year16AverageMonthlyIncome(report)
            case .averageMonthlySpending: year16AverageMonthlySpending(report)
            case .averageMonthlySurplus: year16AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year16HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year16LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year16RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year16SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year16NegativeBalanceMonths(report)
            case .surplusMonths: year16SurplusMonths(report)
            case .shortfallMonths: year16ShortfallMonths(report)
            case .netOutflowMonths: year16NetOutflowMonths(report)
            case .eventsStarting: year16EventsStarting(report)
            case .monthsWithRecurringChanges: year16MonthsWithRecurringChanges(report)
            }
        case 17:
            switch measure {
            case .openingCapital: year17OpeningCapital(report)
            case .closingCapital: year17ClosingCapital(report)
            case .capitalChange: year17CapitalChange(report)
            case .peakCapital: year17PeakCapital(report)
            case .lowestCapital: year17LowestCapital(report)
            case .averageCapital: year17AverageCapital(report)
            case .capitalReturn: year17CapitalReturn(report)
            case .balanceGrowthPercent: year17BalanceGrowthPercent(report)
            case .totalIncome: year17TotalIncome(report)
            case .totalSpending: year17TotalSpending(report)
            case .oneTimeCosts: year17OneTimeCosts(report)
            case .totalOutflows: year17TotalOutflows(report)
            case .largestMonthlyOutflow: year17LargestMonthlyOutflow(report)
            case .recurringSurplus: year17RecurringSurplus(report)
            case .netCashMovement: year17NetCashMovement(report)
            case .averageMonthlyIncome: year17AverageMonthlyIncome(report)
            case .averageMonthlySpending: year17AverageMonthlySpending(report)
            case .averageMonthlySurplus: year17AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year17HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year17LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year17RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year17SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year17NegativeBalanceMonths(report)
            case .surplusMonths: year17SurplusMonths(report)
            case .shortfallMonths: year17ShortfallMonths(report)
            case .netOutflowMonths: year17NetOutflowMonths(report)
            case .eventsStarting: year17EventsStarting(report)
            case .monthsWithRecurringChanges: year17MonthsWithRecurringChanges(report)
            }
        case 18:
            switch measure {
            case .openingCapital: year18OpeningCapital(report)
            case .closingCapital: year18ClosingCapital(report)
            case .capitalChange: year18CapitalChange(report)
            case .peakCapital: year18PeakCapital(report)
            case .lowestCapital: year18LowestCapital(report)
            case .averageCapital: year18AverageCapital(report)
            case .capitalReturn: year18CapitalReturn(report)
            case .balanceGrowthPercent: year18BalanceGrowthPercent(report)
            case .totalIncome: year18TotalIncome(report)
            case .totalSpending: year18TotalSpending(report)
            case .oneTimeCosts: year18OneTimeCosts(report)
            case .totalOutflows: year18TotalOutflows(report)
            case .largestMonthlyOutflow: year18LargestMonthlyOutflow(report)
            case .recurringSurplus: year18RecurringSurplus(report)
            case .netCashMovement: year18NetCashMovement(report)
            case .averageMonthlyIncome: year18AverageMonthlyIncome(report)
            case .averageMonthlySpending: year18AverageMonthlySpending(report)
            case .averageMonthlySurplus: year18AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year18HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year18LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year18RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year18SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year18NegativeBalanceMonths(report)
            case .surplusMonths: year18SurplusMonths(report)
            case .shortfallMonths: year18ShortfallMonths(report)
            case .netOutflowMonths: year18NetOutflowMonths(report)
            case .eventsStarting: year18EventsStarting(report)
            case .monthsWithRecurringChanges: year18MonthsWithRecurringChanges(report)
            }
        case 19:
            switch measure {
            case .openingCapital: year19OpeningCapital(report)
            case .closingCapital: year19ClosingCapital(report)
            case .capitalChange: year19CapitalChange(report)
            case .peakCapital: year19PeakCapital(report)
            case .lowestCapital: year19LowestCapital(report)
            case .averageCapital: year19AverageCapital(report)
            case .capitalReturn: year19CapitalReturn(report)
            case .balanceGrowthPercent: year19BalanceGrowthPercent(report)
            case .totalIncome: year19TotalIncome(report)
            case .totalSpending: year19TotalSpending(report)
            case .oneTimeCosts: year19OneTimeCosts(report)
            case .totalOutflows: year19TotalOutflows(report)
            case .largestMonthlyOutflow: year19LargestMonthlyOutflow(report)
            case .recurringSurplus: year19RecurringSurplus(report)
            case .netCashMovement: year19NetCashMovement(report)
            case .averageMonthlyIncome: year19AverageMonthlyIncome(report)
            case .averageMonthlySpending: year19AverageMonthlySpending(report)
            case .averageMonthlySurplus: year19AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year19HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year19LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year19RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year19SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year19NegativeBalanceMonths(report)
            case .surplusMonths: year19SurplusMonths(report)
            case .shortfallMonths: year19ShortfallMonths(report)
            case .netOutflowMonths: year19NetOutflowMonths(report)
            case .eventsStarting: year19EventsStarting(report)
            case .monthsWithRecurringChanges: year19MonthsWithRecurringChanges(report)
            }
        case 20:
            switch measure {
            case .openingCapital: year20OpeningCapital(report)
            case .closingCapital: year20ClosingCapital(report)
            case .capitalChange: year20CapitalChange(report)
            case .peakCapital: year20PeakCapital(report)
            case .lowestCapital: year20LowestCapital(report)
            case .averageCapital: year20AverageCapital(report)
            case .capitalReturn: year20CapitalReturn(report)
            case .balanceGrowthPercent: year20BalanceGrowthPercent(report)
            case .totalIncome: year20TotalIncome(report)
            case .totalSpending: year20TotalSpending(report)
            case .oneTimeCosts: year20OneTimeCosts(report)
            case .totalOutflows: year20TotalOutflows(report)
            case .largestMonthlyOutflow: year20LargestMonthlyOutflow(report)
            case .recurringSurplus: year20RecurringSurplus(report)
            case .netCashMovement: year20NetCashMovement(report)
            case .averageMonthlyIncome: year20AverageMonthlyIncome(report)
            case .averageMonthlySpending: year20AverageMonthlySpending(report)
            case .averageMonthlySurplus: year20AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year20HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year20LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year20RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year20SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year20NegativeBalanceMonths(report)
            case .surplusMonths: year20SurplusMonths(report)
            case .shortfallMonths: year20ShortfallMonths(report)
            case .netOutflowMonths: year20NetOutflowMonths(report)
            case .eventsStarting: year20EventsStarting(report)
            case .monthsWithRecurringChanges: year20MonthsWithRecurringChanges(report)
            }
        case 21:
            switch measure {
            case .openingCapital: year21OpeningCapital(report)
            case .closingCapital: year21ClosingCapital(report)
            case .capitalChange: year21CapitalChange(report)
            case .peakCapital: year21PeakCapital(report)
            case .lowestCapital: year21LowestCapital(report)
            case .averageCapital: year21AverageCapital(report)
            case .capitalReturn: year21CapitalReturn(report)
            case .balanceGrowthPercent: year21BalanceGrowthPercent(report)
            case .totalIncome: year21TotalIncome(report)
            case .totalSpending: year21TotalSpending(report)
            case .oneTimeCosts: year21OneTimeCosts(report)
            case .totalOutflows: year21TotalOutflows(report)
            case .largestMonthlyOutflow: year21LargestMonthlyOutflow(report)
            case .recurringSurplus: year21RecurringSurplus(report)
            case .netCashMovement: year21NetCashMovement(report)
            case .averageMonthlyIncome: year21AverageMonthlyIncome(report)
            case .averageMonthlySpending: year21AverageMonthlySpending(report)
            case .averageMonthlySurplus: year21AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year21HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year21LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year21RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year21SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year21NegativeBalanceMonths(report)
            case .surplusMonths: year21SurplusMonths(report)
            case .shortfallMonths: year21ShortfallMonths(report)
            case .netOutflowMonths: year21NetOutflowMonths(report)
            case .eventsStarting: year21EventsStarting(report)
            case .monthsWithRecurringChanges: year21MonthsWithRecurringChanges(report)
            }
        case 22:
            switch measure {
            case .openingCapital: year22OpeningCapital(report)
            case .closingCapital: year22ClosingCapital(report)
            case .capitalChange: year22CapitalChange(report)
            case .peakCapital: year22PeakCapital(report)
            case .lowestCapital: year22LowestCapital(report)
            case .averageCapital: year22AverageCapital(report)
            case .capitalReturn: year22CapitalReturn(report)
            case .balanceGrowthPercent: year22BalanceGrowthPercent(report)
            case .totalIncome: year22TotalIncome(report)
            case .totalSpending: year22TotalSpending(report)
            case .oneTimeCosts: year22OneTimeCosts(report)
            case .totalOutflows: year22TotalOutflows(report)
            case .largestMonthlyOutflow: year22LargestMonthlyOutflow(report)
            case .recurringSurplus: year22RecurringSurplus(report)
            case .netCashMovement: year22NetCashMovement(report)
            case .averageMonthlyIncome: year22AverageMonthlyIncome(report)
            case .averageMonthlySpending: year22AverageMonthlySpending(report)
            case .averageMonthlySurplus: year22AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year22HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year22LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year22RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year22SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year22NegativeBalanceMonths(report)
            case .surplusMonths: year22SurplusMonths(report)
            case .shortfallMonths: year22ShortfallMonths(report)
            case .netOutflowMonths: year22NetOutflowMonths(report)
            case .eventsStarting: year22EventsStarting(report)
            case .monthsWithRecurringChanges: year22MonthsWithRecurringChanges(report)
            }
        case 23:
            switch measure {
            case .openingCapital: year23OpeningCapital(report)
            case .closingCapital: year23ClosingCapital(report)
            case .capitalChange: year23CapitalChange(report)
            case .peakCapital: year23PeakCapital(report)
            case .lowestCapital: year23LowestCapital(report)
            case .averageCapital: year23AverageCapital(report)
            case .capitalReturn: year23CapitalReturn(report)
            case .balanceGrowthPercent: year23BalanceGrowthPercent(report)
            case .totalIncome: year23TotalIncome(report)
            case .totalSpending: year23TotalSpending(report)
            case .oneTimeCosts: year23OneTimeCosts(report)
            case .totalOutflows: year23TotalOutflows(report)
            case .largestMonthlyOutflow: year23LargestMonthlyOutflow(report)
            case .recurringSurplus: year23RecurringSurplus(report)
            case .netCashMovement: year23NetCashMovement(report)
            case .averageMonthlyIncome: year23AverageMonthlyIncome(report)
            case .averageMonthlySpending: year23AverageMonthlySpending(report)
            case .averageMonthlySurplus: year23AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year23HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year23LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year23RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year23SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year23NegativeBalanceMonths(report)
            case .surplusMonths: year23SurplusMonths(report)
            case .shortfallMonths: year23ShortfallMonths(report)
            case .netOutflowMonths: year23NetOutflowMonths(report)
            case .eventsStarting: year23EventsStarting(report)
            case .monthsWithRecurringChanges: year23MonthsWithRecurringChanges(report)
            }
        case 24:
            switch measure {
            case .openingCapital: year24OpeningCapital(report)
            case .closingCapital: year24ClosingCapital(report)
            case .capitalChange: year24CapitalChange(report)
            case .peakCapital: year24PeakCapital(report)
            case .lowestCapital: year24LowestCapital(report)
            case .averageCapital: year24AverageCapital(report)
            case .capitalReturn: year24CapitalReturn(report)
            case .balanceGrowthPercent: year24BalanceGrowthPercent(report)
            case .totalIncome: year24TotalIncome(report)
            case .totalSpending: year24TotalSpending(report)
            case .oneTimeCosts: year24OneTimeCosts(report)
            case .totalOutflows: year24TotalOutflows(report)
            case .largestMonthlyOutflow: year24LargestMonthlyOutflow(report)
            case .recurringSurplus: year24RecurringSurplus(report)
            case .netCashMovement: year24NetCashMovement(report)
            case .averageMonthlyIncome: year24AverageMonthlyIncome(report)
            case .averageMonthlySpending: year24AverageMonthlySpending(report)
            case .averageMonthlySurplus: year24AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year24HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year24LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year24RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year24SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year24NegativeBalanceMonths(report)
            case .surplusMonths: year24SurplusMonths(report)
            case .shortfallMonths: year24ShortfallMonths(report)
            case .netOutflowMonths: year24NetOutflowMonths(report)
            case .eventsStarting: year24EventsStarting(report)
            case .monthsWithRecurringChanges: year24MonthsWithRecurringChanges(report)
            }
        case 25:
            switch measure {
            case .openingCapital: year25OpeningCapital(report)
            case .closingCapital: year25ClosingCapital(report)
            case .capitalChange: year25CapitalChange(report)
            case .peakCapital: year25PeakCapital(report)
            case .lowestCapital: year25LowestCapital(report)
            case .averageCapital: year25AverageCapital(report)
            case .capitalReturn: year25CapitalReturn(report)
            case .balanceGrowthPercent: year25BalanceGrowthPercent(report)
            case .totalIncome: year25TotalIncome(report)
            case .totalSpending: year25TotalSpending(report)
            case .oneTimeCosts: year25OneTimeCosts(report)
            case .totalOutflows: year25TotalOutflows(report)
            case .largestMonthlyOutflow: year25LargestMonthlyOutflow(report)
            case .recurringSurplus: year25RecurringSurplus(report)
            case .netCashMovement: year25NetCashMovement(report)
            case .averageMonthlyIncome: year25AverageMonthlyIncome(report)
            case .averageMonthlySpending: year25AverageMonthlySpending(report)
            case .averageMonthlySurplus: year25AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year25HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year25LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year25RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year25SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year25NegativeBalanceMonths(report)
            case .surplusMonths: year25SurplusMonths(report)
            case .shortfallMonths: year25ShortfallMonths(report)
            case .netOutflowMonths: year25NetOutflowMonths(report)
            case .eventsStarting: year25EventsStarting(report)
            case .monthsWithRecurringChanges: year25MonthsWithRecurringChanges(report)
            }
        case 26:
            switch measure {
            case .openingCapital: year26OpeningCapital(report)
            case .closingCapital: year26ClosingCapital(report)
            case .capitalChange: year26CapitalChange(report)
            case .peakCapital: year26PeakCapital(report)
            case .lowestCapital: year26LowestCapital(report)
            case .averageCapital: year26AverageCapital(report)
            case .capitalReturn: year26CapitalReturn(report)
            case .balanceGrowthPercent: year26BalanceGrowthPercent(report)
            case .totalIncome: year26TotalIncome(report)
            case .totalSpending: year26TotalSpending(report)
            case .oneTimeCosts: year26OneTimeCosts(report)
            case .totalOutflows: year26TotalOutflows(report)
            case .largestMonthlyOutflow: year26LargestMonthlyOutflow(report)
            case .recurringSurplus: year26RecurringSurplus(report)
            case .netCashMovement: year26NetCashMovement(report)
            case .averageMonthlyIncome: year26AverageMonthlyIncome(report)
            case .averageMonthlySpending: year26AverageMonthlySpending(report)
            case .averageMonthlySurplus: year26AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year26HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year26LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year26RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year26SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year26NegativeBalanceMonths(report)
            case .surplusMonths: year26SurplusMonths(report)
            case .shortfallMonths: year26ShortfallMonths(report)
            case .netOutflowMonths: year26NetOutflowMonths(report)
            case .eventsStarting: year26EventsStarting(report)
            case .monthsWithRecurringChanges: year26MonthsWithRecurringChanges(report)
            }
        case 27:
            switch measure {
            case .openingCapital: year27OpeningCapital(report)
            case .closingCapital: year27ClosingCapital(report)
            case .capitalChange: year27CapitalChange(report)
            case .peakCapital: year27PeakCapital(report)
            case .lowestCapital: year27LowestCapital(report)
            case .averageCapital: year27AverageCapital(report)
            case .capitalReturn: year27CapitalReturn(report)
            case .balanceGrowthPercent: year27BalanceGrowthPercent(report)
            case .totalIncome: year27TotalIncome(report)
            case .totalSpending: year27TotalSpending(report)
            case .oneTimeCosts: year27OneTimeCosts(report)
            case .totalOutflows: year27TotalOutflows(report)
            case .largestMonthlyOutflow: year27LargestMonthlyOutflow(report)
            case .recurringSurplus: year27RecurringSurplus(report)
            case .netCashMovement: year27NetCashMovement(report)
            case .averageMonthlyIncome: year27AverageMonthlyIncome(report)
            case .averageMonthlySpending: year27AverageMonthlySpending(report)
            case .averageMonthlySurplus: year27AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year27HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year27LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year27RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year27SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year27NegativeBalanceMonths(report)
            case .surplusMonths: year27SurplusMonths(report)
            case .shortfallMonths: year27ShortfallMonths(report)
            case .netOutflowMonths: year27NetOutflowMonths(report)
            case .eventsStarting: year27EventsStarting(report)
            case .monthsWithRecurringChanges: year27MonthsWithRecurringChanges(report)
            }
        case 28:
            switch measure {
            case .openingCapital: year28OpeningCapital(report)
            case .closingCapital: year28ClosingCapital(report)
            case .capitalChange: year28CapitalChange(report)
            case .peakCapital: year28PeakCapital(report)
            case .lowestCapital: year28LowestCapital(report)
            case .averageCapital: year28AverageCapital(report)
            case .capitalReturn: year28CapitalReturn(report)
            case .balanceGrowthPercent: year28BalanceGrowthPercent(report)
            case .totalIncome: year28TotalIncome(report)
            case .totalSpending: year28TotalSpending(report)
            case .oneTimeCosts: year28OneTimeCosts(report)
            case .totalOutflows: year28TotalOutflows(report)
            case .largestMonthlyOutflow: year28LargestMonthlyOutflow(report)
            case .recurringSurplus: year28RecurringSurplus(report)
            case .netCashMovement: year28NetCashMovement(report)
            case .averageMonthlyIncome: year28AverageMonthlyIncome(report)
            case .averageMonthlySpending: year28AverageMonthlySpending(report)
            case .averageMonthlySurplus: year28AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year28HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year28LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year28RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year28SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year28NegativeBalanceMonths(report)
            case .surplusMonths: year28SurplusMonths(report)
            case .shortfallMonths: year28ShortfallMonths(report)
            case .netOutflowMonths: year28NetOutflowMonths(report)
            case .eventsStarting: year28EventsStarting(report)
            case .monthsWithRecurringChanges: year28MonthsWithRecurringChanges(report)
            }
        case 29:
            switch measure {
            case .openingCapital: year29OpeningCapital(report)
            case .closingCapital: year29ClosingCapital(report)
            case .capitalChange: year29CapitalChange(report)
            case .peakCapital: year29PeakCapital(report)
            case .lowestCapital: year29LowestCapital(report)
            case .averageCapital: year29AverageCapital(report)
            case .capitalReturn: year29CapitalReturn(report)
            case .balanceGrowthPercent: year29BalanceGrowthPercent(report)
            case .totalIncome: year29TotalIncome(report)
            case .totalSpending: year29TotalSpending(report)
            case .oneTimeCosts: year29OneTimeCosts(report)
            case .totalOutflows: year29TotalOutflows(report)
            case .largestMonthlyOutflow: year29LargestMonthlyOutflow(report)
            case .recurringSurplus: year29RecurringSurplus(report)
            case .netCashMovement: year29NetCashMovement(report)
            case .averageMonthlyIncome: year29AverageMonthlyIncome(report)
            case .averageMonthlySpending: year29AverageMonthlySpending(report)
            case .averageMonthlySurplus: year29AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year29HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year29LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year29RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year29SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year29NegativeBalanceMonths(report)
            case .surplusMonths: year29SurplusMonths(report)
            case .shortfallMonths: year29ShortfallMonths(report)
            case .netOutflowMonths: year29NetOutflowMonths(report)
            case .eventsStarting: year29EventsStarting(report)
            case .monthsWithRecurringChanges: year29MonthsWithRecurringChanges(report)
            }
        case 30:
            switch measure {
            case .openingCapital: year30OpeningCapital(report)
            case .closingCapital: year30ClosingCapital(report)
            case .capitalChange: year30CapitalChange(report)
            case .peakCapital: year30PeakCapital(report)
            case .lowestCapital: year30LowestCapital(report)
            case .averageCapital: year30AverageCapital(report)
            case .capitalReturn: year30CapitalReturn(report)
            case .balanceGrowthPercent: year30BalanceGrowthPercent(report)
            case .totalIncome: year30TotalIncome(report)
            case .totalSpending: year30TotalSpending(report)
            case .oneTimeCosts: year30OneTimeCosts(report)
            case .totalOutflows: year30TotalOutflows(report)
            case .largestMonthlyOutflow: year30LargestMonthlyOutflow(report)
            case .recurringSurplus: year30RecurringSurplus(report)
            case .netCashMovement: year30NetCashMovement(report)
            case .averageMonthlyIncome: year30AverageMonthlyIncome(report)
            case .averageMonthlySpending: year30AverageMonthlySpending(report)
            case .averageMonthlySurplus: year30AverageMonthlySurplus(report)
            case .highestMonthlySurplus: year30HighestMonthlySurplus(report)
            case .lowestMonthlySurplus: year30LowestMonthlySurplus(report)
            case .recurringSavingsPercent: year30RecurringSavingsPercent(report)
            case .spendingCoverageMonths: year30SpendingCoverageMonths(report)
            case .negativeBalanceMonths: year30NegativeBalanceMonths(report)
            case .surplusMonths: year30SurplusMonths(report)
            case .shortfallMonths: year30ShortfallMonths(report)
            case .netOutflowMonths: year30NetOutflowMonths(report)
            case .eventsStarting: year30EventsStarting(report)
            case .monthsWithRecurringChanges: year30MonthsWithRecurringChanges(report)
            }
        default: nil
        }
    }

    private static func year01OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.openingCapital)
    }

    private static func year01ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.closingCapital)
    }

    private static func year01CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.capitalChange)
    }

    private static func year01PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.peakCapital)
    }

    private static func year01LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.lowestCapital)
    }

    private static func year01AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.averageCapital)
    }

    private static func year01CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.capitalReturn)
    }

    private static func year01BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.balanceGrowthPercent)
    }

    private static func year01TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.totalIncome)
    }

    private static func year01TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.totalSpending)
    }

    private static func year01OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.oneTimeCosts)
    }

    private static func year01TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.totalOutflows)
    }

    private static func year01LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.largestMonthlyOutflow)
    }

    private static func year01RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.recurringSurplus)
    }

    private static func year01NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.netCashMovement)
    }

    private static func year01AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.averageMonthlyIncome)
    }

    private static func year01AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.averageMonthlySpending)
    }

    private static func year01AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.averageMonthlySurplus)
    }

    private static func year01HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.highestMonthlySurplus)
    }

    private static func year01LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.lowestMonthlySurplus)
    }

    private static func year01RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.recurringSavingsPercent)
    }

    private static func year01SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.spendingCoverageMonths)
    }

    private static func year01NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.negativeBalanceMonths)
    }

    private static func year01SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.surplusMonths)
    }

    private static func year01ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.shortfallMonths)
    }

    private static func year01NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.netOutflowMonths)
    }

    private static func year01EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.eventsStarting)
    }

    private static func year01MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 1, at: \.monthsWithRecurringChanges)
    }

    private static func year02OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.openingCapital)
    }

    private static func year02ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.closingCapital)
    }

    private static func year02CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.capitalChange)
    }

    private static func year02PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.peakCapital)
    }

    private static func year02LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.lowestCapital)
    }

    private static func year02AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.averageCapital)
    }

    private static func year02CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.capitalReturn)
    }

    private static func year02BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.balanceGrowthPercent)
    }

    private static func year02TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.totalIncome)
    }

    private static func year02TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.totalSpending)
    }

    private static func year02OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.oneTimeCosts)
    }

    private static func year02TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.totalOutflows)
    }

    private static func year02LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.largestMonthlyOutflow)
    }

    private static func year02RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.recurringSurplus)
    }

    private static func year02NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.netCashMovement)
    }

    private static func year02AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.averageMonthlyIncome)
    }

    private static func year02AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.averageMonthlySpending)
    }

    private static func year02AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.averageMonthlySurplus)
    }

    private static func year02HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.highestMonthlySurplus)
    }

    private static func year02LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.lowestMonthlySurplus)
    }

    private static func year02RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.recurringSavingsPercent)
    }

    private static func year02SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.spendingCoverageMonths)
    }

    private static func year02NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.negativeBalanceMonths)
    }

    private static func year02SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.surplusMonths)
    }

    private static func year02ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.shortfallMonths)
    }

    private static func year02NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.netOutflowMonths)
    }

    private static func year02EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.eventsStarting)
    }

    private static func year02MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 2, at: \.monthsWithRecurringChanges)
    }

    private static func year03OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.openingCapital)
    }

    private static func year03ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.closingCapital)
    }

    private static func year03CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.capitalChange)
    }

    private static func year03PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.peakCapital)
    }

    private static func year03LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.lowestCapital)
    }

    private static func year03AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.averageCapital)
    }

    private static func year03CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.capitalReturn)
    }

    private static func year03BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.balanceGrowthPercent)
    }

    private static func year03TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.totalIncome)
    }

    private static func year03TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.totalSpending)
    }

    private static func year03OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.oneTimeCosts)
    }

    private static func year03TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.totalOutflows)
    }

    private static func year03LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.largestMonthlyOutflow)
    }

    private static func year03RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.recurringSurplus)
    }

    private static func year03NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.netCashMovement)
    }

    private static func year03AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.averageMonthlyIncome)
    }

    private static func year03AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.averageMonthlySpending)
    }

    private static func year03AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.averageMonthlySurplus)
    }

    private static func year03HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.highestMonthlySurplus)
    }

    private static func year03LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.lowestMonthlySurplus)
    }

    private static func year03RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.recurringSavingsPercent)
    }

    private static func year03SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.spendingCoverageMonths)
    }

    private static func year03NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.negativeBalanceMonths)
    }

    private static func year03SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.surplusMonths)
    }

    private static func year03ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.shortfallMonths)
    }

    private static func year03NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.netOutflowMonths)
    }

    private static func year03EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.eventsStarting)
    }

    private static func year03MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 3, at: \.monthsWithRecurringChanges)
    }

    private static func year04OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.openingCapital)
    }

    private static func year04ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.closingCapital)
    }

    private static func year04CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.capitalChange)
    }

    private static func year04PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.peakCapital)
    }

    private static func year04LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.lowestCapital)
    }

    private static func year04AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.averageCapital)
    }

    private static func year04CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.capitalReturn)
    }

    private static func year04BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.balanceGrowthPercent)
    }

    private static func year04TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.totalIncome)
    }

    private static func year04TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.totalSpending)
    }

    private static func year04OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.oneTimeCosts)
    }

    private static func year04TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.totalOutflows)
    }

    private static func year04LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.largestMonthlyOutflow)
    }

    private static func year04RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.recurringSurplus)
    }

    private static func year04NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.netCashMovement)
    }

    private static func year04AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.averageMonthlyIncome)
    }

    private static func year04AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.averageMonthlySpending)
    }

    private static func year04AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.averageMonthlySurplus)
    }

    private static func year04HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.highestMonthlySurplus)
    }

    private static func year04LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.lowestMonthlySurplus)
    }

    private static func year04RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.recurringSavingsPercent)
    }

    private static func year04SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.spendingCoverageMonths)
    }

    private static func year04NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.negativeBalanceMonths)
    }

    private static func year04SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.surplusMonths)
    }

    private static func year04ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.shortfallMonths)
    }

    private static func year04NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.netOutflowMonths)
    }

    private static func year04EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.eventsStarting)
    }

    private static func year04MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 4, at: \.monthsWithRecurringChanges)
    }

    private static func year05OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.openingCapital)
    }

    private static func year05ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.closingCapital)
    }

    private static func year05CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.capitalChange)
    }

    private static func year05PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.peakCapital)
    }

    private static func year05LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.lowestCapital)
    }

    private static func year05AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.averageCapital)
    }

    private static func year05CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.capitalReturn)
    }

    private static func year05BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.balanceGrowthPercent)
    }

    private static func year05TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.totalIncome)
    }

    private static func year05TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.totalSpending)
    }

    private static func year05OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.oneTimeCosts)
    }

    private static func year05TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.totalOutflows)
    }

    private static func year05LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.largestMonthlyOutflow)
    }

    private static func year05RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.recurringSurplus)
    }

    private static func year05NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.netCashMovement)
    }

    private static func year05AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.averageMonthlyIncome)
    }

    private static func year05AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.averageMonthlySpending)
    }

    private static func year05AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.averageMonthlySurplus)
    }

    private static func year05HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.highestMonthlySurplus)
    }

    private static func year05LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.lowestMonthlySurplus)
    }

    private static func year05RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.recurringSavingsPercent)
    }

    private static func year05SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.spendingCoverageMonths)
    }

    private static func year05NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.negativeBalanceMonths)
    }

    private static func year05SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.surplusMonths)
    }

    private static func year05ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.shortfallMonths)
    }

    private static func year05NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.netOutflowMonths)
    }

    private static func year05EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.eventsStarting)
    }

    private static func year05MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 5, at: \.monthsWithRecurringChanges)
    }

    private static func year06OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.openingCapital)
    }

    private static func year06ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.closingCapital)
    }

    private static func year06CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.capitalChange)
    }

    private static func year06PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.peakCapital)
    }

    private static func year06LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.lowestCapital)
    }

    private static func year06AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.averageCapital)
    }

    private static func year06CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.capitalReturn)
    }

    private static func year06BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.balanceGrowthPercent)
    }

    private static func year06TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.totalIncome)
    }

    private static func year06TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.totalSpending)
    }

    private static func year06OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.oneTimeCosts)
    }

    private static func year06TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.totalOutflows)
    }

    private static func year06LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.largestMonthlyOutflow)
    }

    private static func year06RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.recurringSurplus)
    }

    private static func year06NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.netCashMovement)
    }

    private static func year06AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.averageMonthlyIncome)
    }

    private static func year06AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.averageMonthlySpending)
    }

    private static func year06AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.averageMonthlySurplus)
    }

    private static func year06HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.highestMonthlySurplus)
    }

    private static func year06LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.lowestMonthlySurplus)
    }

    private static func year06RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.recurringSavingsPercent)
    }

    private static func year06SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.spendingCoverageMonths)
    }

    private static func year06NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.negativeBalanceMonths)
    }

    private static func year06SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.surplusMonths)
    }

    private static func year06ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.shortfallMonths)
    }

    private static func year06NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.netOutflowMonths)
    }

    private static func year06EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.eventsStarting)
    }

    private static func year06MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 6, at: \.monthsWithRecurringChanges)
    }

    private static func year07OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.openingCapital)
    }

    private static func year07ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.closingCapital)
    }

    private static func year07CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.capitalChange)
    }

    private static func year07PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.peakCapital)
    }

    private static func year07LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.lowestCapital)
    }

    private static func year07AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.averageCapital)
    }

    private static func year07CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.capitalReturn)
    }

    private static func year07BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.balanceGrowthPercent)
    }

    private static func year07TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.totalIncome)
    }

    private static func year07TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.totalSpending)
    }

    private static func year07OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.oneTimeCosts)
    }

    private static func year07TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.totalOutflows)
    }

    private static func year07LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.largestMonthlyOutflow)
    }

    private static func year07RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.recurringSurplus)
    }

    private static func year07NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.netCashMovement)
    }

    private static func year07AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.averageMonthlyIncome)
    }

    private static func year07AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.averageMonthlySpending)
    }

    private static func year07AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.averageMonthlySurplus)
    }

    private static func year07HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.highestMonthlySurplus)
    }

    private static func year07LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.lowestMonthlySurplus)
    }

    private static func year07RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.recurringSavingsPercent)
    }

    private static func year07SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.spendingCoverageMonths)
    }

    private static func year07NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.negativeBalanceMonths)
    }

    private static func year07SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.surplusMonths)
    }

    private static func year07ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.shortfallMonths)
    }

    private static func year07NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.netOutflowMonths)
    }

    private static func year07EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.eventsStarting)
    }

    private static func year07MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 7, at: \.monthsWithRecurringChanges)
    }

    private static func year08OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.openingCapital)
    }

    private static func year08ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.closingCapital)
    }

    private static func year08CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.capitalChange)
    }

    private static func year08PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.peakCapital)
    }

    private static func year08LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.lowestCapital)
    }

    private static func year08AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.averageCapital)
    }

    private static func year08CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.capitalReturn)
    }

    private static func year08BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.balanceGrowthPercent)
    }

    private static func year08TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.totalIncome)
    }

    private static func year08TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.totalSpending)
    }

    private static func year08OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.oneTimeCosts)
    }

    private static func year08TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.totalOutflows)
    }

    private static func year08LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.largestMonthlyOutflow)
    }

    private static func year08RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.recurringSurplus)
    }

    private static func year08NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.netCashMovement)
    }

    private static func year08AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.averageMonthlyIncome)
    }

    private static func year08AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.averageMonthlySpending)
    }

    private static func year08AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.averageMonthlySurplus)
    }

    private static func year08HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.highestMonthlySurplus)
    }

    private static func year08LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.lowestMonthlySurplus)
    }

    private static func year08RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.recurringSavingsPercent)
    }

    private static func year08SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.spendingCoverageMonths)
    }

    private static func year08NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.negativeBalanceMonths)
    }

    private static func year08SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.surplusMonths)
    }

    private static func year08ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.shortfallMonths)
    }

    private static func year08NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.netOutflowMonths)
    }

    private static func year08EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.eventsStarting)
    }

    private static func year08MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 8, at: \.monthsWithRecurringChanges)
    }

    private static func year09OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.openingCapital)
    }

    private static func year09ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.closingCapital)
    }

    private static func year09CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.capitalChange)
    }

    private static func year09PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.peakCapital)
    }

    private static func year09LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.lowestCapital)
    }

    private static func year09AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.averageCapital)
    }

    private static func year09CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.capitalReturn)
    }

    private static func year09BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.balanceGrowthPercent)
    }

    private static func year09TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.totalIncome)
    }

    private static func year09TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.totalSpending)
    }

    private static func year09OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.oneTimeCosts)
    }

    private static func year09TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.totalOutflows)
    }

    private static func year09LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.largestMonthlyOutflow)
    }

    private static func year09RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.recurringSurplus)
    }

    private static func year09NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.netCashMovement)
    }

    private static func year09AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.averageMonthlyIncome)
    }

    private static func year09AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.averageMonthlySpending)
    }

    private static func year09AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.averageMonthlySurplus)
    }

    private static func year09HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.highestMonthlySurplus)
    }

    private static func year09LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.lowestMonthlySurplus)
    }

    private static func year09RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.recurringSavingsPercent)
    }

    private static func year09SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.spendingCoverageMonths)
    }

    private static func year09NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.negativeBalanceMonths)
    }

    private static func year09SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.surplusMonths)
    }

    private static func year09ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.shortfallMonths)
    }

    private static func year09NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.netOutflowMonths)
    }

    private static func year09EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.eventsStarting)
    }

    private static func year09MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 9, at: \.monthsWithRecurringChanges)
    }

    private static func year10OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.openingCapital)
    }

    private static func year10ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.closingCapital)
    }

    private static func year10CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.capitalChange)
    }

    private static func year10PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.peakCapital)
    }

    private static func year10LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.lowestCapital)
    }

    private static func year10AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.averageCapital)
    }

    private static func year10CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.capitalReturn)
    }

    private static func year10BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.balanceGrowthPercent)
    }

    private static func year10TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.totalIncome)
    }

    private static func year10TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.totalSpending)
    }

    private static func year10OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.oneTimeCosts)
    }

    private static func year10TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.totalOutflows)
    }

    private static func year10LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.largestMonthlyOutflow)
    }

    private static func year10RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.recurringSurplus)
    }

    private static func year10NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.netCashMovement)
    }

    private static func year10AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.averageMonthlyIncome)
    }

    private static func year10AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.averageMonthlySpending)
    }

    private static func year10AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.averageMonthlySurplus)
    }

    private static func year10HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.highestMonthlySurplus)
    }

    private static func year10LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.lowestMonthlySurplus)
    }

    private static func year10RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.recurringSavingsPercent)
    }

    private static func year10SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.spendingCoverageMonths)
    }

    private static func year10NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.negativeBalanceMonths)
    }

    private static func year10SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.surplusMonths)
    }

    private static func year10ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.shortfallMonths)
    }

    private static func year10NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.netOutflowMonths)
    }

    private static func year10EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.eventsStarting)
    }

    private static func year10MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 10, at: \.monthsWithRecurringChanges)
    }

    private static func year11OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.openingCapital)
    }

    private static func year11ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.closingCapital)
    }

    private static func year11CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.capitalChange)
    }

    private static func year11PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.peakCapital)
    }

    private static func year11LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.lowestCapital)
    }

    private static func year11AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.averageCapital)
    }

    private static func year11CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.capitalReturn)
    }

    private static func year11BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.balanceGrowthPercent)
    }

    private static func year11TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.totalIncome)
    }

    private static func year11TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.totalSpending)
    }

    private static func year11OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.oneTimeCosts)
    }

    private static func year11TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.totalOutflows)
    }

    private static func year11LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.largestMonthlyOutflow)
    }

    private static func year11RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.recurringSurplus)
    }

    private static func year11NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.netCashMovement)
    }

    private static func year11AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.averageMonthlyIncome)
    }

    private static func year11AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.averageMonthlySpending)
    }

    private static func year11AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.averageMonthlySurplus)
    }

    private static func year11HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.highestMonthlySurplus)
    }

    private static func year11LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.lowestMonthlySurplus)
    }

    private static func year11RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.recurringSavingsPercent)
    }

    private static func year11SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.spendingCoverageMonths)
    }

    private static func year11NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.negativeBalanceMonths)
    }

    private static func year11SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.surplusMonths)
    }

    private static func year11ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.shortfallMonths)
    }

    private static func year11NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.netOutflowMonths)
    }

    private static func year11EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.eventsStarting)
    }

    private static func year11MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 11, at: \.monthsWithRecurringChanges)
    }

    private static func year12OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.openingCapital)
    }

    private static func year12ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.closingCapital)
    }

    private static func year12CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.capitalChange)
    }

    private static func year12PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.peakCapital)
    }

    private static func year12LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.lowestCapital)
    }

    private static func year12AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.averageCapital)
    }

    private static func year12CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.capitalReturn)
    }

    private static func year12BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.balanceGrowthPercent)
    }

    private static func year12TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.totalIncome)
    }

    private static func year12TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.totalSpending)
    }

    private static func year12OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.oneTimeCosts)
    }

    private static func year12TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.totalOutflows)
    }

    private static func year12LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.largestMonthlyOutflow)
    }

    private static func year12RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.recurringSurplus)
    }

    private static func year12NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.netCashMovement)
    }

    private static func year12AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.averageMonthlyIncome)
    }

    private static func year12AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.averageMonthlySpending)
    }

    private static func year12AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.averageMonthlySurplus)
    }

    private static func year12HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.highestMonthlySurplus)
    }

    private static func year12LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.lowestMonthlySurplus)
    }

    private static func year12RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.recurringSavingsPercent)
    }

    private static func year12SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.spendingCoverageMonths)
    }

    private static func year12NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.negativeBalanceMonths)
    }

    private static func year12SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.surplusMonths)
    }

    private static func year12ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.shortfallMonths)
    }

    private static func year12NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.netOutflowMonths)
    }

    private static func year12EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.eventsStarting)
    }

    private static func year12MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 12, at: \.monthsWithRecurringChanges)
    }

    private static func year13OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.openingCapital)
    }

    private static func year13ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.closingCapital)
    }

    private static func year13CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.capitalChange)
    }

    private static func year13PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.peakCapital)
    }

    private static func year13LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.lowestCapital)
    }

    private static func year13AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.averageCapital)
    }

    private static func year13CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.capitalReturn)
    }

    private static func year13BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.balanceGrowthPercent)
    }

    private static func year13TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.totalIncome)
    }

    private static func year13TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.totalSpending)
    }

    private static func year13OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.oneTimeCosts)
    }

    private static func year13TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.totalOutflows)
    }

    private static func year13LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.largestMonthlyOutflow)
    }

    private static func year13RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.recurringSurplus)
    }

    private static func year13NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.netCashMovement)
    }

    private static func year13AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.averageMonthlyIncome)
    }

    private static func year13AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.averageMonthlySpending)
    }

    private static func year13AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.averageMonthlySurplus)
    }

    private static func year13HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.highestMonthlySurplus)
    }

    private static func year13LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.lowestMonthlySurplus)
    }

    private static func year13RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.recurringSavingsPercent)
    }

    private static func year13SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.spendingCoverageMonths)
    }

    private static func year13NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.negativeBalanceMonths)
    }

    private static func year13SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.surplusMonths)
    }

    private static func year13ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.shortfallMonths)
    }

    private static func year13NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.netOutflowMonths)
    }

    private static func year13EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.eventsStarting)
    }

    private static func year13MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 13, at: \.monthsWithRecurringChanges)
    }

    private static func year14OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.openingCapital)
    }

    private static func year14ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.closingCapital)
    }

    private static func year14CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.capitalChange)
    }

    private static func year14PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.peakCapital)
    }

    private static func year14LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.lowestCapital)
    }

    private static func year14AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.averageCapital)
    }

    private static func year14CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.capitalReturn)
    }

    private static func year14BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.balanceGrowthPercent)
    }

    private static func year14TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.totalIncome)
    }

    private static func year14TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.totalSpending)
    }

    private static func year14OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.oneTimeCosts)
    }

    private static func year14TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.totalOutflows)
    }

    private static func year14LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.largestMonthlyOutflow)
    }

    private static func year14RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.recurringSurplus)
    }

    private static func year14NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.netCashMovement)
    }

    private static func year14AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.averageMonthlyIncome)
    }

    private static func year14AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.averageMonthlySpending)
    }

    private static func year14AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.averageMonthlySurplus)
    }

    private static func year14HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.highestMonthlySurplus)
    }

    private static func year14LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.lowestMonthlySurplus)
    }

    private static func year14RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.recurringSavingsPercent)
    }

    private static func year14SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.spendingCoverageMonths)
    }

    private static func year14NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.negativeBalanceMonths)
    }

    private static func year14SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.surplusMonths)
    }

    private static func year14ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.shortfallMonths)
    }

    private static func year14NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.netOutflowMonths)
    }

    private static func year14EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.eventsStarting)
    }

    private static func year14MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 14, at: \.monthsWithRecurringChanges)
    }

    private static func year15OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.openingCapital)
    }

    private static func year15ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.closingCapital)
    }

    private static func year15CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.capitalChange)
    }

    private static func year15PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.peakCapital)
    }

    private static func year15LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.lowestCapital)
    }

    private static func year15AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.averageCapital)
    }

    private static func year15CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.capitalReturn)
    }

    private static func year15BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.balanceGrowthPercent)
    }

    private static func year15TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.totalIncome)
    }

    private static func year15TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.totalSpending)
    }

    private static func year15OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.oneTimeCosts)
    }

    private static func year15TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.totalOutflows)
    }

    private static func year15LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.largestMonthlyOutflow)
    }

    private static func year15RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.recurringSurplus)
    }

    private static func year15NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.netCashMovement)
    }

    private static func year15AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.averageMonthlyIncome)
    }

    private static func year15AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.averageMonthlySpending)
    }

    private static func year15AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.averageMonthlySurplus)
    }

    private static func year15HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.highestMonthlySurplus)
    }

    private static func year15LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.lowestMonthlySurplus)
    }

    private static func year15RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.recurringSavingsPercent)
    }

    private static func year15SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.spendingCoverageMonths)
    }

    private static func year15NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.negativeBalanceMonths)
    }

    private static func year15SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.surplusMonths)
    }

    private static func year15ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.shortfallMonths)
    }

    private static func year15NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.netOutflowMonths)
    }

    private static func year15EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.eventsStarting)
    }

    private static func year15MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 15, at: \.monthsWithRecurringChanges)
    }

    private static func year16OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.openingCapital)
    }

    private static func year16ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.closingCapital)
    }

    private static func year16CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.capitalChange)
    }

    private static func year16PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.peakCapital)
    }

    private static func year16LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.lowestCapital)
    }

    private static func year16AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.averageCapital)
    }

    private static func year16CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.capitalReturn)
    }

    private static func year16BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.balanceGrowthPercent)
    }

    private static func year16TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.totalIncome)
    }

    private static func year16TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.totalSpending)
    }

    private static func year16OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.oneTimeCosts)
    }

    private static func year16TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.totalOutflows)
    }

    private static func year16LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.largestMonthlyOutflow)
    }

    private static func year16RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.recurringSurplus)
    }

    private static func year16NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.netCashMovement)
    }

    private static func year16AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.averageMonthlyIncome)
    }

    private static func year16AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.averageMonthlySpending)
    }

    private static func year16AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.averageMonthlySurplus)
    }

    private static func year16HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.highestMonthlySurplus)
    }

    private static func year16LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.lowestMonthlySurplus)
    }

    private static func year16RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.recurringSavingsPercent)
    }

    private static func year16SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.spendingCoverageMonths)
    }

    private static func year16NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.negativeBalanceMonths)
    }

    private static func year16SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.surplusMonths)
    }

    private static func year16ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.shortfallMonths)
    }

    private static func year16NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.netOutflowMonths)
    }

    private static func year16EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.eventsStarting)
    }

    private static func year16MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 16, at: \.monthsWithRecurringChanges)
    }

    private static func year17OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.openingCapital)
    }

    private static func year17ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.closingCapital)
    }

    private static func year17CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.capitalChange)
    }

    private static func year17PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.peakCapital)
    }

    private static func year17LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.lowestCapital)
    }

    private static func year17AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.averageCapital)
    }

    private static func year17CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.capitalReturn)
    }

    private static func year17BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.balanceGrowthPercent)
    }

    private static func year17TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.totalIncome)
    }

    private static func year17TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.totalSpending)
    }

    private static func year17OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.oneTimeCosts)
    }

    private static func year17TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.totalOutflows)
    }

    private static func year17LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.largestMonthlyOutflow)
    }

    private static func year17RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.recurringSurplus)
    }

    private static func year17NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.netCashMovement)
    }

    private static func year17AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.averageMonthlyIncome)
    }

    private static func year17AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.averageMonthlySpending)
    }

    private static func year17AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.averageMonthlySurplus)
    }

    private static func year17HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.highestMonthlySurplus)
    }

    private static func year17LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.lowestMonthlySurplus)
    }

    private static func year17RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.recurringSavingsPercent)
    }

    private static func year17SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.spendingCoverageMonths)
    }

    private static func year17NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.negativeBalanceMonths)
    }

    private static func year17SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.surplusMonths)
    }

    private static func year17ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.shortfallMonths)
    }

    private static func year17NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.netOutflowMonths)
    }

    private static func year17EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.eventsStarting)
    }

    private static func year17MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 17, at: \.monthsWithRecurringChanges)
    }

    private static func year18OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.openingCapital)
    }

    private static func year18ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.closingCapital)
    }

    private static func year18CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.capitalChange)
    }

    private static func year18PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.peakCapital)
    }

    private static func year18LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.lowestCapital)
    }

    private static func year18AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.averageCapital)
    }

    private static func year18CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.capitalReturn)
    }

    private static func year18BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.balanceGrowthPercent)
    }

    private static func year18TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.totalIncome)
    }

    private static func year18TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.totalSpending)
    }

    private static func year18OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.oneTimeCosts)
    }

    private static func year18TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.totalOutflows)
    }

    private static func year18LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.largestMonthlyOutflow)
    }

    private static func year18RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.recurringSurplus)
    }

    private static func year18NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.netCashMovement)
    }

    private static func year18AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.averageMonthlyIncome)
    }

    private static func year18AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.averageMonthlySpending)
    }

    private static func year18AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.averageMonthlySurplus)
    }

    private static func year18HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.highestMonthlySurplus)
    }

    private static func year18LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.lowestMonthlySurplus)
    }

    private static func year18RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.recurringSavingsPercent)
    }

    private static func year18SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.spendingCoverageMonths)
    }

    private static func year18NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.negativeBalanceMonths)
    }

    private static func year18SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.surplusMonths)
    }

    private static func year18ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.shortfallMonths)
    }

    private static func year18NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.netOutflowMonths)
    }

    private static func year18EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.eventsStarting)
    }

    private static func year18MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 18, at: \.monthsWithRecurringChanges)
    }

    private static func year19OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.openingCapital)
    }

    private static func year19ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.closingCapital)
    }

    private static func year19CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.capitalChange)
    }

    private static func year19PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.peakCapital)
    }

    private static func year19LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.lowestCapital)
    }

    private static func year19AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.averageCapital)
    }

    private static func year19CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.capitalReturn)
    }

    private static func year19BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.balanceGrowthPercent)
    }

    private static func year19TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.totalIncome)
    }

    private static func year19TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.totalSpending)
    }

    private static func year19OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.oneTimeCosts)
    }

    private static func year19TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.totalOutflows)
    }

    private static func year19LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.largestMonthlyOutflow)
    }

    private static func year19RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.recurringSurplus)
    }

    private static func year19NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.netCashMovement)
    }

    private static func year19AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.averageMonthlyIncome)
    }

    private static func year19AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.averageMonthlySpending)
    }

    private static func year19AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.averageMonthlySurplus)
    }

    private static func year19HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.highestMonthlySurplus)
    }

    private static func year19LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.lowestMonthlySurplus)
    }

    private static func year19RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.recurringSavingsPercent)
    }

    private static func year19SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.spendingCoverageMonths)
    }

    private static func year19NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.negativeBalanceMonths)
    }

    private static func year19SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.surplusMonths)
    }

    private static func year19ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.shortfallMonths)
    }

    private static func year19NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.netOutflowMonths)
    }

    private static func year19EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.eventsStarting)
    }

    private static func year19MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 19, at: \.monthsWithRecurringChanges)
    }

    private static func year20OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.openingCapital)
    }

    private static func year20ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.closingCapital)
    }

    private static func year20CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.capitalChange)
    }

    private static func year20PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.peakCapital)
    }

    private static func year20LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.lowestCapital)
    }

    private static func year20AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.averageCapital)
    }

    private static func year20CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.capitalReturn)
    }

    private static func year20BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.balanceGrowthPercent)
    }

    private static func year20TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.totalIncome)
    }

    private static func year20TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.totalSpending)
    }

    private static func year20OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.oneTimeCosts)
    }

    private static func year20TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.totalOutflows)
    }

    private static func year20LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.largestMonthlyOutflow)
    }

    private static func year20RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.recurringSurplus)
    }

    private static func year20NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.netCashMovement)
    }

    private static func year20AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.averageMonthlyIncome)
    }

    private static func year20AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.averageMonthlySpending)
    }

    private static func year20AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.averageMonthlySurplus)
    }

    private static func year20HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.highestMonthlySurplus)
    }

    private static func year20LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.lowestMonthlySurplus)
    }

    private static func year20RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.recurringSavingsPercent)
    }

    private static func year20SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.spendingCoverageMonths)
    }

    private static func year20NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.negativeBalanceMonths)
    }

    private static func year20SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.surplusMonths)
    }

    private static func year20ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.shortfallMonths)
    }

    private static func year20NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.netOutflowMonths)
    }

    private static func year20EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.eventsStarting)
    }

    private static func year20MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 20, at: \.monthsWithRecurringChanges)
    }

    private static func year21OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.openingCapital)
    }

    private static func year21ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.closingCapital)
    }

    private static func year21CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.capitalChange)
    }

    private static func year21PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.peakCapital)
    }

    private static func year21LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.lowestCapital)
    }

    private static func year21AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.averageCapital)
    }

    private static func year21CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.capitalReturn)
    }

    private static func year21BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.balanceGrowthPercent)
    }

    private static func year21TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.totalIncome)
    }

    private static func year21TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.totalSpending)
    }

    private static func year21OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.oneTimeCosts)
    }

    private static func year21TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.totalOutflows)
    }

    private static func year21LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.largestMonthlyOutflow)
    }

    private static func year21RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.recurringSurplus)
    }

    private static func year21NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.netCashMovement)
    }

    private static func year21AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.averageMonthlyIncome)
    }

    private static func year21AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.averageMonthlySpending)
    }

    private static func year21AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.averageMonthlySurplus)
    }

    private static func year21HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.highestMonthlySurplus)
    }

    private static func year21LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.lowestMonthlySurplus)
    }

    private static func year21RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.recurringSavingsPercent)
    }

    private static func year21SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.spendingCoverageMonths)
    }

    private static func year21NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.negativeBalanceMonths)
    }

    private static func year21SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.surplusMonths)
    }

    private static func year21ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.shortfallMonths)
    }

    private static func year21NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.netOutflowMonths)
    }

    private static func year21EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.eventsStarting)
    }

    private static func year21MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 21, at: \.monthsWithRecurringChanges)
    }

    private static func year22OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.openingCapital)
    }

    private static func year22ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.closingCapital)
    }

    private static func year22CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.capitalChange)
    }

    private static func year22PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.peakCapital)
    }

    private static func year22LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.lowestCapital)
    }

    private static func year22AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.averageCapital)
    }

    private static func year22CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.capitalReturn)
    }

    private static func year22BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.balanceGrowthPercent)
    }

    private static func year22TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.totalIncome)
    }

    private static func year22TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.totalSpending)
    }

    private static func year22OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.oneTimeCosts)
    }

    private static func year22TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.totalOutflows)
    }

    private static func year22LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.largestMonthlyOutflow)
    }

    private static func year22RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.recurringSurplus)
    }

    private static func year22NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.netCashMovement)
    }

    private static func year22AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.averageMonthlyIncome)
    }

    private static func year22AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.averageMonthlySpending)
    }

    private static func year22AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.averageMonthlySurplus)
    }

    private static func year22HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.highestMonthlySurplus)
    }

    private static func year22LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.lowestMonthlySurplus)
    }

    private static func year22RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.recurringSavingsPercent)
    }

    private static func year22SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.spendingCoverageMonths)
    }

    private static func year22NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.negativeBalanceMonths)
    }

    private static func year22SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.surplusMonths)
    }

    private static func year22ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.shortfallMonths)
    }

    private static func year22NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.netOutflowMonths)
    }

    private static func year22EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.eventsStarting)
    }

    private static func year22MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 22, at: \.monthsWithRecurringChanges)
    }

    private static func year23OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.openingCapital)
    }

    private static func year23ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.closingCapital)
    }

    private static func year23CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.capitalChange)
    }

    private static func year23PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.peakCapital)
    }

    private static func year23LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.lowestCapital)
    }

    private static func year23AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.averageCapital)
    }

    private static func year23CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.capitalReturn)
    }

    private static func year23BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.balanceGrowthPercent)
    }

    private static func year23TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.totalIncome)
    }

    private static func year23TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.totalSpending)
    }

    private static func year23OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.oneTimeCosts)
    }

    private static func year23TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.totalOutflows)
    }

    private static func year23LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.largestMonthlyOutflow)
    }

    private static func year23RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.recurringSurplus)
    }

    private static func year23NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.netCashMovement)
    }

    private static func year23AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.averageMonthlyIncome)
    }

    private static func year23AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.averageMonthlySpending)
    }

    private static func year23AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.averageMonthlySurplus)
    }

    private static func year23HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.highestMonthlySurplus)
    }

    private static func year23LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.lowestMonthlySurplus)
    }

    private static func year23RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.recurringSavingsPercent)
    }

    private static func year23SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.spendingCoverageMonths)
    }

    private static func year23NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.negativeBalanceMonths)
    }

    private static func year23SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.surplusMonths)
    }

    private static func year23ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.shortfallMonths)
    }

    private static func year23NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.netOutflowMonths)
    }

    private static func year23EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.eventsStarting)
    }

    private static func year23MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 23, at: \.monthsWithRecurringChanges)
    }

    private static func year24OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.openingCapital)
    }

    private static func year24ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.closingCapital)
    }

    private static func year24CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.capitalChange)
    }

    private static func year24PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.peakCapital)
    }

    private static func year24LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.lowestCapital)
    }

    private static func year24AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.averageCapital)
    }

    private static func year24CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.capitalReturn)
    }

    private static func year24BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.balanceGrowthPercent)
    }

    private static func year24TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.totalIncome)
    }

    private static func year24TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.totalSpending)
    }

    private static func year24OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.oneTimeCosts)
    }

    private static func year24TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.totalOutflows)
    }

    private static func year24LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.largestMonthlyOutflow)
    }

    private static func year24RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.recurringSurplus)
    }

    private static func year24NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.netCashMovement)
    }

    private static func year24AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.averageMonthlyIncome)
    }

    private static func year24AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.averageMonthlySpending)
    }

    private static func year24AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.averageMonthlySurplus)
    }

    private static func year24HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.highestMonthlySurplus)
    }

    private static func year24LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.lowestMonthlySurplus)
    }

    private static func year24RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.recurringSavingsPercent)
    }

    private static func year24SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.spendingCoverageMonths)
    }

    private static func year24NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.negativeBalanceMonths)
    }

    private static func year24SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.surplusMonths)
    }

    private static func year24ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.shortfallMonths)
    }

    private static func year24NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.netOutflowMonths)
    }

    private static func year24EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.eventsStarting)
    }

    private static func year24MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 24, at: \.monthsWithRecurringChanges)
    }

    private static func year25OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.openingCapital)
    }

    private static func year25ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.closingCapital)
    }

    private static func year25CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.capitalChange)
    }

    private static func year25PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.peakCapital)
    }

    private static func year25LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.lowestCapital)
    }

    private static func year25AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.averageCapital)
    }

    private static func year25CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.capitalReturn)
    }

    private static func year25BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.balanceGrowthPercent)
    }

    private static func year25TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.totalIncome)
    }

    private static func year25TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.totalSpending)
    }

    private static func year25OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.oneTimeCosts)
    }

    private static func year25TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.totalOutflows)
    }

    private static func year25LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.largestMonthlyOutflow)
    }

    private static func year25RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.recurringSurplus)
    }

    private static func year25NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.netCashMovement)
    }

    private static func year25AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.averageMonthlyIncome)
    }

    private static func year25AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.averageMonthlySpending)
    }

    private static func year25AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.averageMonthlySurplus)
    }

    private static func year25HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.highestMonthlySurplus)
    }

    private static func year25LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.lowestMonthlySurplus)
    }

    private static func year25RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.recurringSavingsPercent)
    }

    private static func year25SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.spendingCoverageMonths)
    }

    private static func year25NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.negativeBalanceMonths)
    }

    private static func year25SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.surplusMonths)
    }

    private static func year25ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.shortfallMonths)
    }

    private static func year25NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.netOutflowMonths)
    }

    private static func year25EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.eventsStarting)
    }

    private static func year25MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 25, at: \.monthsWithRecurringChanges)
    }

    private static func year26OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.openingCapital)
    }

    private static func year26ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.closingCapital)
    }

    private static func year26CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.capitalChange)
    }

    private static func year26PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.peakCapital)
    }

    private static func year26LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.lowestCapital)
    }

    private static func year26AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.averageCapital)
    }

    private static func year26CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.capitalReturn)
    }

    private static func year26BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.balanceGrowthPercent)
    }

    private static func year26TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.totalIncome)
    }

    private static func year26TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.totalSpending)
    }

    private static func year26OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.oneTimeCosts)
    }

    private static func year26TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.totalOutflows)
    }

    private static func year26LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.largestMonthlyOutflow)
    }

    private static func year26RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.recurringSurplus)
    }

    private static func year26NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.netCashMovement)
    }

    private static func year26AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.averageMonthlyIncome)
    }

    private static func year26AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.averageMonthlySpending)
    }

    private static func year26AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.averageMonthlySurplus)
    }

    private static func year26HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.highestMonthlySurplus)
    }

    private static func year26LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.lowestMonthlySurplus)
    }

    private static func year26RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.recurringSavingsPercent)
    }

    private static func year26SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.spendingCoverageMonths)
    }

    private static func year26NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.negativeBalanceMonths)
    }

    private static func year26SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.surplusMonths)
    }

    private static func year26ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.shortfallMonths)
    }

    private static func year26NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.netOutflowMonths)
    }

    private static func year26EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.eventsStarting)
    }

    private static func year26MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 26, at: \.monthsWithRecurringChanges)
    }

    private static func year27OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.openingCapital)
    }

    private static func year27ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.closingCapital)
    }

    private static func year27CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.capitalChange)
    }

    private static func year27PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.peakCapital)
    }

    private static func year27LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.lowestCapital)
    }

    private static func year27AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.averageCapital)
    }

    private static func year27CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.capitalReturn)
    }

    private static func year27BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.balanceGrowthPercent)
    }

    private static func year27TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.totalIncome)
    }

    private static func year27TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.totalSpending)
    }

    private static func year27OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.oneTimeCosts)
    }

    private static func year27TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.totalOutflows)
    }

    private static func year27LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.largestMonthlyOutflow)
    }

    private static func year27RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.recurringSurplus)
    }

    private static func year27NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.netCashMovement)
    }

    private static func year27AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.averageMonthlyIncome)
    }

    private static func year27AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.averageMonthlySpending)
    }

    private static func year27AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.averageMonthlySurplus)
    }

    private static func year27HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.highestMonthlySurplus)
    }

    private static func year27LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.lowestMonthlySurplus)
    }

    private static func year27RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.recurringSavingsPercent)
    }

    private static func year27SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.spendingCoverageMonths)
    }

    private static func year27NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.negativeBalanceMonths)
    }

    private static func year27SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.surplusMonths)
    }

    private static func year27ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.shortfallMonths)
    }

    private static func year27NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.netOutflowMonths)
    }

    private static func year27EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.eventsStarting)
    }

    private static func year27MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 27, at: \.monthsWithRecurringChanges)
    }

    private static func year28OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.openingCapital)
    }

    private static func year28ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.closingCapital)
    }

    private static func year28CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.capitalChange)
    }

    private static func year28PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.peakCapital)
    }

    private static func year28LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.lowestCapital)
    }

    private static func year28AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.averageCapital)
    }

    private static func year28CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.capitalReturn)
    }

    private static func year28BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.balanceGrowthPercent)
    }

    private static func year28TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.totalIncome)
    }

    private static func year28TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.totalSpending)
    }

    private static func year28OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.oneTimeCosts)
    }

    private static func year28TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.totalOutflows)
    }

    private static func year28LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.largestMonthlyOutflow)
    }

    private static func year28RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.recurringSurplus)
    }

    private static func year28NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.netCashMovement)
    }

    private static func year28AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.averageMonthlyIncome)
    }

    private static func year28AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.averageMonthlySpending)
    }

    private static func year28AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.averageMonthlySurplus)
    }

    private static func year28HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.highestMonthlySurplus)
    }

    private static func year28LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.lowestMonthlySurplus)
    }

    private static func year28RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.recurringSavingsPercent)
    }

    private static func year28SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.spendingCoverageMonths)
    }

    private static func year28NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.negativeBalanceMonths)
    }

    private static func year28SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.surplusMonths)
    }

    private static func year28ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.shortfallMonths)
    }

    private static func year28NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.netOutflowMonths)
    }

    private static func year28EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.eventsStarting)
    }

    private static func year28MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 28, at: \.monthsWithRecurringChanges)
    }

    private static func year29OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.openingCapital)
    }

    private static func year29ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.closingCapital)
    }

    private static func year29CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.capitalChange)
    }

    private static func year29PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.peakCapital)
    }

    private static func year29LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.lowestCapital)
    }

    private static func year29AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.averageCapital)
    }

    private static func year29CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.capitalReturn)
    }

    private static func year29BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.balanceGrowthPercent)
    }

    private static func year29TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.totalIncome)
    }

    private static func year29TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.totalSpending)
    }

    private static func year29OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.oneTimeCosts)
    }

    private static func year29TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.totalOutflows)
    }

    private static func year29LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.largestMonthlyOutflow)
    }

    private static func year29RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.recurringSurplus)
    }

    private static func year29NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.netCashMovement)
    }

    private static func year29AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.averageMonthlyIncome)
    }

    private static func year29AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.averageMonthlySpending)
    }

    private static func year29AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.averageMonthlySurplus)
    }

    private static func year29HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.highestMonthlySurplus)
    }

    private static func year29LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.lowestMonthlySurplus)
    }

    private static func year29RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.recurringSavingsPercent)
    }

    private static func year29SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.spendingCoverageMonths)
    }

    private static func year29NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.negativeBalanceMonths)
    }

    private static func year29SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.surplusMonths)
    }

    private static func year29ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.shortfallMonths)
    }

    private static func year29NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.netOutflowMonths)
    }

    private static func year29EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.eventsStarting)
    }

    private static func year29MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 29, at: \.monthsWithRecurringChanges)
    }

    private static func year30OpeningCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.openingCapital)
    }

    private static func year30ClosingCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.closingCapital)
    }

    private static func year30CapitalChange(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.capitalChange)
    }

    private static func year30PeakCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.peakCapital)
    }

    private static func year30LowestCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.lowestCapital)
    }

    private static func year30AverageCapital(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.averageCapital)
    }

    private static func year30CapitalReturn(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.capitalReturn)
    }

    private static func year30BalanceGrowthPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.balanceGrowthPercent)
    }

    private static func year30TotalIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.totalIncome)
    }

    private static func year30TotalSpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.totalSpending)
    }

    private static func year30OneTimeCosts(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.oneTimeCosts)
    }

    private static func year30TotalOutflows(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.totalOutflows)
    }

    private static func year30LargestMonthlyOutflow(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.largestMonthlyOutflow)
    }

    private static func year30RecurringSurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.recurringSurplus)
    }

    private static func year30NetCashMovement(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.netCashMovement)
    }

    private static func year30AverageMonthlyIncome(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.averageMonthlyIncome)
    }

    private static func year30AverageMonthlySpending(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.averageMonthlySpending)
    }

    private static func year30AverageMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.averageMonthlySurplus)
    }

    private static func year30HighestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.highestMonthlySurplus)
    }

    private static func year30LowestMonthlySurplus(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.lowestMonthlySurplus)
    }

    private static func year30RecurringSavingsPercent(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.recurringSavingsPercent)
    }

    private static func year30SpendingCoverageMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.spendingCoverageMonths)
    }

    private static func year30NegativeBalanceMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.negativeBalanceMonths)
    }

    private static func year30SurplusMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.surplusMonths)
    }

    private static func year30ShortfallMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.shortfallMonths)
    }

    private static func year30NetOutflowMonths(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.netOutflowMonths)
    }

    private static func year30EventsStarting(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.eventsStarting)
    }

    private static func year30MonthsWithRecurringChanges(_ report: FarslopeAnnualReport) -> Double? {
        report.summaryValue(in: 30, at: \.monthsWithRecurringChanges)
    }
}
