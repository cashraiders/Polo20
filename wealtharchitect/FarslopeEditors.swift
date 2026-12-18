import SwiftUI
import UIKit

struct FarslopeNumberDraft: Equatable {
    let range: ClosedRange<Double>
    let signed: Bool
    var text: String

    init(_ value: Double, in range: ClosedRange<Double>) {
        self.range = range
        signed = range.lowerBound < 0
        text = value.formatted(.number.locale(.current).grouping(.never).precision(.fractionLength(0...2)))
    }

    var value: Double? {
        let input = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let separator = Locale.current.decimalSeparator ?? "."
        let normalized = input.replacingOccurrences(of: separator, with: ".")
            .replacingOccurrences(of: "−", with: "-")
        guard normalized.range(of: #"^[+-]?(?:[0-9]+(?:\.[0-9]{0,2})?|\.[0-9]{1,2})$"#, options: .regularExpression) != nil,
              let parsed = Double(normalized), parsed.isFinite, range.contains(parsed) else { return nil }
        return parsed
    }

    var rangeDescription: String {
        "Enter \(range.lowerBound.formatted(.number)) to \(range.upperBound.formatted(.number))."
    }
}

struct FarslopeEditorField<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(.subheadline.weight(.medium)).foregroundStyle(FarslopeInk.label)
            content
        }
    }
}

struct FarslopeNumberField: View {
    let title: String
    var unit: String?
    @Binding var draft: FarslopeNumberDraft
    @FocusState private var focused: Bool

    var body: some View {
        FarslopeEditorField(title: title) {
            HStack {
                TextField(title, text: $draft.text, prompt: Text("0").foregroundStyle(FarslopeInk.muted))
                    .keyboardType(draft.signed ? .numbersAndPunctuation : .decimalPad)
                    .font(.system(.title3, design: .rounded, weight: .medium)).monospacedDigit()
                    .focused($focused)
                    .accessibilityIdentifier(title)
                if let unit {
                    Text(unit).font(.caption.weight(.semibold))
                        .foregroundStyle(focused ? FarslopeInk.mint : FarslopeInk.muted)
                        .padding(.horizontal, 9).padding(.vertical, 5)
                        .background(FarslopeInk.backdrop.opacity(0.55), in: Capsule())
                        .accessibilityHidden(true)
                }
            }
            .modifier(FarslopeFieldFrame(tint: draft.value == nil ? FarslopeInk.coral : focused ? FarslopeInk.mint : nil))
            if draft.value == nil {
                Text(draft.rangeDescription).font(.caption).foregroundStyle(FarslopeInk.coral)
            }
        }
    }
}

struct FarslopeFieldFrame: ViewModifier {
    var tint: Color? = nil

    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 12)
            .frame(minHeight: 49)
            .foregroundStyle(FarslopeInk.label)
            .background(FarslopeInk.raised, in: RoundedRectangle(cornerRadius: FarslopeMetrics.field))
            .overlay {
                RoundedRectangle(cornerRadius: FarslopeMetrics.field)
                    .strokeBorder(tint?.opacity(0.78) ?? FarslopeInk.line, lineWidth: tint == nil ? 0.8 : 1.4)
                    .allowsHitTesting(false)
            }
    }
}

struct FarslopeEditorSection<Content: View>: View {
    let title: String
    var symbol: String? = nil
    var tint = FarslopeInk.mint
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 9) {
                if let symbol {
                    Image(systemName: symbol).foregroundStyle(tint).font(.headline)
                        .accessibilityHidden(true)
                }
                Text(title).font(.headline).tracking(-0.3)
                    .foregroundStyle(FarslopeInk.label)
                    .accessibilityAddTraits(.isHeader)
            }
            content
        }
        .padding(17)
        .frame(maxWidth: .infinity, alignment: .leading)
        .modifier(FarslopeCard())
    }
}

struct FarslopeEditorBar: ViewModifier {
    let title: String
    let canSave: Bool
    let close: () -> Void
    let save: () -> Void

    func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .scrollDismissesKeyboard(.interactively)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: close)
                }
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .fontWeight(.semibold)
                        .disabled(!canSave)
                }
            }
    }
}

struct FarslopeBaselineEditor: View {
    let workspace: FarslopeWorkspace
    let coordinator: FarslopeCoordinator
    @State private var opening: FarslopeNumberDraft
    @State private var income: FarslopeNumberDraft
    @State private var expenses: FarslopeNumberDraft
    @State private var returns: FarslopeNumberDraft
    @State private var inflation: FarslopeNumberDraft
    @State private var years: Int
    @State private var currency: FarslopeCurrency

    init(workspace: FarslopeWorkspace, coordinator: FarslopeCoordinator) {
        self.workspace = workspace
        self.coordinator = coordinator
        let baseline = workspace.baseline
        _opening = State(initialValue: .init(baseline.openingCapital, in: -1_000_000_000...1_000_000_000))
        _income = State(initialValue: .init(baseline.monthlyIncome, in: 0...1_000_000))
        _expenses = State(initialValue: .init(baseline.monthlySpending, in: 0...1_000_000))
        _returns = State(initialValue: .init(baseline.annualReturn, in: -25...25))
        _inflation = State(initialValue: .init(baseline.annualCostGrowth, in: -10...25))
        _years = State(initialValue: baseline.years)
        _currency = State(initialValue: baseline.currency)
    }

    var body: some View {
        FarslopePage {
            cashFlow
            FarslopeEditorSection(title: "Starting position", symbol: "wallet.pass", tint: FarslopeInk.sky) {
                HStack {
                    Text("Plan currency").font(.subheadline.weight(.medium))
                    Spacer()
                    Picker("Currency", selection: $currency) {
                        ForEach(FarslopeCurrency.allCases) { currency in
                            Text(currency.rawValue).tag(currency)
                        }
                    }
                    .tint(FarslopeInk.mint)
                }
                Text("Use this currency for all amounts. Changing it won’t convert existing values.")
                    .font(.footnote).foregroundStyle(FarslopeInk.muted)
                FarslopeNumberField(title: "Starting capital", unit: currency.rawValue, draft: $opening)
                FarslopeNumberField(title: "Monthly take-home income", unit: currency.rawValue, draft: $income)
                FarslopeNumberField(title: "Monthly spending", unit: currency.rawValue, draft: $expenses)
            }

            FarslopeEditorSection(title: "Projection", symbol: "chart.line.uptrend.xyaxis") {
                HStack {
                    Text("Forecast horizon").font(.subheadline.weight(.medium))
                    Spacer()
                    FarslopeYearPicker(
                        title: "Forecast horizon", years: 1..<(FarslopeBaseline.maximumYears + 1),
                        reportingPeriod: false, selection: $years
                    )
                }
                FarslopeNumberField(title: "Annual capital return", unit: "%", draft: $returns)
                FarslopeNumberField(title: "Annual cost growth", unit: "%", draft: $inflation)
                Text("Return applies to positive capital. Cost growth applies to baseline spending.")
                    .font(.caption).foregroundStyle(FarslopeInk.muted)
            }
        }
        .modifier(FarslopeEditorBar(
            title: "Baseline", canSave: validBaseline != nil,
            close: coordinator.dismissSheet, save: save
        ))
    }

    private var cashFlow: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let received = income.value, let spent = expenses.value, received != 0 || spent != 0 {
                let net = received - spent
                FarslopeKicker(net < 0 ? "Monthly shortfall" : "Monthly surplus",
                               tint: net < 0 ? FarslopeInk.coral : FarslopeInk.mint)
                Text(currency.amount(abs(net)))
                    .font(.system(.largeTitle, design: .rounded, weight: .semibold)).tracking(-1.3).monospacedDigit()
                    .lineLimit(1).minimumScaleFactor(0.66)
            } else {
                Text("Your starting point").font(.title2.bold()).tracking(-0.6)
                Text("Enter your take-home income and usual monthly spending.")
                    .font(.subheadline).foregroundStyle(FarslopeInk.muted)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: 250, alignment: .leading)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 76, alignment: .leading)
        .padding(17)
        .background(alignment: .trailing) {
            FarslopeVista(scene: .dawn)
                .frame(width: 223)
                .mask(LinearGradient(stops: [
                    .init(color: .clear, location: 0), .init(color: .white.opacity(0.14), location: 0.44),
                    .init(color: .white.opacity(0.9), location: 1)
                ], startPoint: .leading, endPoint: .trailing))
        }
        .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
        .modifier(FarslopeCard())
    }

    private var validBaseline: FarslopeBaseline? {
        guard let opening = opening.value, let income = income.value, let expenses = expenses.value,
              let returns = returns.value, let inflation = inflation.value else { return nil }
        return FarslopeBaseline(
            openingCapital: opening, monthlyIncome: income, monthlySpending: expenses,
            annualReturn: returns, annualCostGrowth: inflation, years: years, currency: currency
        )
    }

    private func save() {
        guard let validBaseline else { return }
        workspace.saveBaseline(validBaseline)
        coordinator.dismissSheet()
    }
}

struct FarslopeMonthInput: View {
    let title: String
    let workspace: FarslopeWorkspace
    @Binding var input: String

    static func month(_ text: String) -> Int? {
        guard let value = Int(text.trimmingCharacters(in: .whitespacesAndNewlines)), (1...360).contains(value) else { return nil }
        return value
    }

    var body: some View {
        FarslopeEditorField(title: title) {
            HStack {
                TextField(title, text: $input, prompt: Text("12"))
                    .keyboardType(.numberPad)
                    .font(.body.monospacedDigit())
                    .accessibilityIdentifier(title)
                if let month = Self.month(input) {
                    Text(workspace.label(month))
                        .font(.caption.monospaced()).foregroundStyle(FarslopeInk.amber)
                }
            }
            .modifier(FarslopeFieldFrame())
            if let month = Self.month(input) {
                if month > workspace.baseline.years * 12 {
                    Text("This date is beyond your current forecast horizon.")
                        .font(.caption).foregroundStyle(FarslopeInk.amber)
                }
            } else {
                Text("Enter a month from 1 to 360.")
                    .font(.caption).foregroundStyle(FarslopeInk.coral)
            }
        }
    }
}

struct FarslopeChangeDraft: Identifiable {
    let id: UUID
    var kind: FarslopeChangeKind
    var month: String
    var duration: String
    var income: FarslopeNumberDraft
    var expense: FarslopeNumberDraft
    var upfront: FarslopeNumberDraft

    init(_ change: FarslopeChange) {
        id = change.id
        kind = change.kind
        month = String(change.month)
        duration = String(change.duration)
        income = .init(change.incomeDelta, in: -1_000_000...1_000_000)
        expense = .init(change.spendingDelta, in: -1_000_000...1_000_000)
        upfront = .init(change.upfrontCost, in: 0...1_000_000_000)
    }

    var durationValue: Int? {
        guard let value = Int(duration.trimmingCharacters(in: .whitespacesAndNewlines)),
              (0...360).contains(value) else { return nil }
        return value
    }

    var change: FarslopeChange? {
        guard let month = FarslopeMonthInput.month(month), let durationValue,
              let income = income.value, let expense = expense.value, let upfront = upfront.value,
              income != 0 || expense != 0 || upfront != 0 else { return nil }
        return .init(id: id, kind: kind, month: month, duration: durationValue,
                     incomeDelta: income, spendingDelta: expense, upfrontCost: upfront)
    }
}

struct FarslopeScenarioEditor: View {
    let workspace: FarslopeWorkspace
    let coordinator: FarslopeCoordinator
    let original: FarslopeScenario?
    @State private var title: String
    @State private var changes: [FarslopeChangeDraft]
    @State private var confirmRemoval = false

    init(workspace: FarslopeWorkspace, coordinator: FarslopeCoordinator, scenario: FarslopeScenario?) {
        self.workspace = workspace
        self.coordinator = coordinator
        original = scenario
        _title = State(initialValue: scenario?.title ?? "")
        _changes = State(initialValue: (scenario?.changes ?? [FarslopeChange()]).map { FarslopeChangeDraft($0) })
    }

    var body: some View {
        FarslopePage {
            FarslopeEditorSection(title: "Scenario details", symbol: "arrow.triangle.branch", tint: FarslopeInk.iris) {
                FarslopeEditorField(title: "Scenario name") {
                    TextField("Name this scenario", text: $title)
                        .textInputAutocapitalization(.sentences)
                        .accessibilityIdentifier("scenario.name")
                        .modifier(FarslopeFieldFrame())
                }
                if cleanTitle.count > 60 {
                    Text("Use 60 characters or fewer.").font(.caption).foregroundStyle(FarslopeInk.coral)
                }
                Text("Use negative numbers for reductions. Include at least one nonzero amount per event.")
                    .font(.caption).foregroundStyle(FarslopeInk.muted)
            }

            ForEach($changes) { $draft in
                FarslopeEditorSection(title: "Life event", symbol: draft.kind.symbol, tint: FarslopeInk.iris) {
                    Picker("Event type", selection: $draft.kind) {
                        ForEach(FarslopeChangeKind.allCases) { kind in
                            Label(kind.rawValue, systemImage: kind.symbol).tag(kind)
                        }
                    }
                    .tint(FarslopeInk.mint)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    FarslopeMonthInput(title: "Start month from baseline", workspace: workspace, input: $draft.month)
                    FarslopeEditorField(title: "Recurring duration in months") {
                        TextField("Recurring duration in months", text: $draft.duration)
                            .keyboardType(.numberPad).font(.body.monospacedDigit())
                            .modifier(FarslopeFieldFrame())
                        Text(draft.durationValue == nil ? "Enter 0 to 360." : "Use 0 to continue through the horizon.")
                            .font(.caption)
                            .foregroundStyle(draft.durationValue == nil ? FarslopeInk.coral : FarslopeInk.muted)
                    }
                    FarslopeNumberField(title: "Monthly income change", unit: workspace.currency.rawValue, draft: $draft.income)
                    FarslopeNumberField(title: "Monthly spending change", unit: workspace.currency.rawValue, draft: $draft.expense)
                    FarslopeNumberField(title: "One-time cost", unit: workspace.currency.rawValue, draft: $draft.upfront)

                    if changes.count > 1 {
                        let id = draft.id
                        Button("Remove event", role: .destructive) {
                            changes.removeAll { $0.id == id }
                        }
                        .foregroundStyle(FarslopeInk.coral)
                        .frame(minHeight: 44)
                    }
                }
            }

            Button {
                changes.append(.init(FarslopeChange()))
            } label: {
                Label("Add another event", systemImage: "plus")
            }
            .buttonStyle(FarslopePrimaryStyle(filled: false))

            if original != nil {
                Button("Delete scenario", role: .destructive) { confirmRemoval = true }
                    .foregroundStyle(FarslopeInk.coral)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .modifier(FarslopeEditorBar(
            title: original == nil ? "New scenario" : "Edit scenario",
            canSave: !cleanTitle.isEmpty && cleanTitle.count <= 60 && changes.allSatisfy { $0.change != nil },
            close: coordinator.dismissSheet, save: save
        ))
        .confirmationDialog("Delete this scenario?", isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                if let original { workspace.removeScenario(original) }
                coordinator.tidyPaths(using: workspace)
                coordinator.dismissSheet()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Its events will be removed from your plan.")
        }
    }

    private var cleanTitle: String { title.trimmingCharacters(in: .whitespacesAndNewlines) }

    private func save() {
        let validatedChanges = changes.compactMap(\.change)
        guard !cleanTitle.isEmpty, cleanTitle.count <= 60, validatedChanges.count == changes.count else { return }
        workspace.saveScenario(.init(id: original?.id ?? UUID(), title: cleanTitle, changes: validatedChanges))
        coordinator.dismissSheet()
    }
}

struct FarslopeGoalEditor: View {
    let workspace: FarslopeWorkspace
    let coordinator: FarslopeCoordinator
    let original: FarslopeGoal?
    @State private var title: String
    @State private var kind: FarslopeGoalKind
    @State private var amount: FarslopeNumberDraft
    @State private var month: String
    @State private var confirmRemoval = false

    init(workspace: FarslopeWorkspace, coordinator: FarslopeCoordinator, goal: FarslopeGoal?) {
        self.workspace = workspace
        self.coordinator = coordinator
        original = goal
        _title = State(initialValue: goal?.title ?? "")
        _kind = State(initialValue: goal?.kind ?? .buffer)
        _amount = State(initialValue: .init(goal?.amount ?? 0, in: 0...1_000_000_000))
        _month = State(initialValue: String(goal?.month ?? 12))
    }

    var body: some View {
        FarslopePage {
            FarslopeEditorSection(title: "Savings checkpoint", symbol: kind.symbol, tint: FarslopeInk.amber) {
                FarslopeEditorField(title: "Goal name") {
                    TextField("Name this goal", text: $title)
                        .textInputAutocapitalization(.sentences)
                        .accessibilityIdentifier("goal.name")
                        .modifier(FarslopeFieldFrame())
                }
                if cleanTitle.count > 60 {
                    Text("Use 60 characters or fewer.").font(.caption).foregroundStyle(FarslopeInk.coral)
                }

                Picker("Goal type", selection: $kind) {
                    ForEach(FarslopeGoalKind.allCases) { kind in
                        Label(kind.rawValue, systemImage: kind.symbol).tag(kind)
                    }
                }
                .tint(FarslopeInk.mint)
                .frame(maxWidth: .infinity, alignment: .leading)

                FarslopeNumberField(title: "Target amount", unit: workspace.currency.rawValue, draft: $amount)
                if amount.value == 0 {
                    Text("Enter a target greater than zero.").font(.caption).foregroundStyle(FarslopeInk.muted)
                }
                FarslopeMonthInput(title: "Target month from baseline", workspace: workspace, input: $month)
            }

            Text("Goals check available capital on a date. To model spending that money, add a one-time cost in a scenario.")
                .font(.footnote).foregroundStyle(FarslopeInk.muted)
                .padding(.horizontal, 3)

            if original != nil {
                Button("Delete goal", role: .destructive) { confirmRemoval = true }
                    .foregroundStyle(FarslopeInk.coral)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .modifier(FarslopeEditorBar(
            title: original == nil ? "New goal" : "Edit goal", canSave: validGoal,
            close: coordinator.dismissSheet, save: save
        ))
        .confirmationDialog("Delete this goal?", isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                if let original { workspace.removeGoal(original) }
                coordinator.dismissSheet()
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("This checkpoint will be removed from your timeline.")
        }
    }

    private var cleanTitle: String { title.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var validGoal: Bool {
        !cleanTitle.isEmpty && cleanTitle.count <= 60 && (amount.value ?? 0) > 0 && FarslopeMonthInput.month(month) != nil
    }

    private func save() {
        guard validGoal, let amount = amount.value, let month = FarslopeMonthInput.month(month) else { return }
        workspace.saveGoal(.init(id: original?.id ?? UUID(), title: cleanTitle, kind: kind, amount: amount, month: month))
        coordinator.dismissSheet()
    }
}
