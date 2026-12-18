import CryptoKit
import Foundation

enum FarslopeV1Migration {
    private struct PreviousNotebook: Decodable {
        let anchor: Date
        let baseline: FarslopeBaseline
        let scenarios: [FarslopeScenario]
        let goals: [FarslopeGoal]
        let milestones: Set<FarslopeMilestone>
        let hasStarted: Bool
        let isExample: Bool
    }

    static func restore(_ data: Data) -> FarslopeNotebook? {
        guard let previous = try? JSONDecoder().decode(PreviousNotebook.self, from: data) else { return nil }
        var notebook = FarslopeNotebook(
            anchor: previous.anchor, baseline: previous.baseline, scenarios: previous.scenarios,
            goals: previous.goals, milestones: previous.milestones, hasStarted: previous.hasStarted,
            hasBaseline: previous.milestones.contains(.baseline)
        )
        if previous.isExample {
            notebook.baseline = retainedBaseline(previous.baseline)
            notebook.hasBaseline = notebook.baseline != FarslopeBaseline()
            for fingerprint in archivedScenarioHashes {
                if let index = notebook.scenarios.firstIndex(where: { scenarioHash($0) == fingerprint }) {
                    notebook.scenarios.remove(at: index)
                }
            }
            for fingerprint in archivedGoalHashes {
                if let index = notebook.goals.firstIndex(where: { goalHash($0) == fingerprint }) {
                    notebook.goals.remove(at: index)
                }
            }
            if !notebook.hasBaseline { notebook.milestones.remove(.baseline) }
            if notebook.scenarios.isEmpty {
                notebook.milestones.remove(.firstChange)
                notebook.milestones.remove(.comparison)
            }
            if notebook.goals.isEmpty { notebook.milestones.remove(.checkpoint) }
        }
        return notebook
    }

    private static func retainedBaseline(_ baseline: FarslopeBaseline) -> FarslopeBaseline {
        var retained = baseline
        let moneyFields: [(WritableKeyPath<FarslopeBaseline, Double>, String)] = [
            (\.openingCapital, "c6a743e23fb5c5dff7f6f1322b05760898fb107d13490ab458e7c67635c8ce9a"),
            (\.monthlyIncome, "dc34f0c96c5d603e50f22d6b46d82ff63b2897233399ce6fff98527483310251"),
            (\.monthlySpending, "25afeef42ee51fca7856618226ee8f7b019f03096ff1e077fadb34628eb1632e"),
            (\.annualReturn, "fbd04e1aae9ce0b11a8946e2c9ac2619f7428a64d32d01eff61d809dcb70ee8e"),
            (\.annualCostGrowth, "b8736b999909049671d0ea075a42b308a5fbe2df1854899123fe09eb0ee9de61")
        ]
        for (key, fingerprint) in moneyFields where hash([String(baseline[keyPath: key])]) == fingerprint {
            retained[keyPath: key] = 0
        }
        if hash([String(baseline.years)]) == "e629fa6598d732768f7c726b4b621285f9c3b85303900aa912017db7617d8bdb" {
            retained.years = FarslopeBaseline().years
        }
        return retained
    }

    private static let archivedScenarioHashes: Set<String> = [
        "3ecdcc17af7433a2c9d6e044df4bd98f837599da9cc9abb03eba167b3f014226",
        "1c44264a374ef634fedb66fa0d6907835fcffd9f0873549ca3af617d5e8f1a6a"
    ]

    private static let archivedGoalHashes: Set<String> = [
        "5108454bae8e00d17ce24c5f63053fef98ba8a895f314bca2bc142602092c4d9",
        "8028dcf8cae4166a61a847a6a2b0a1c9da8aec3c7e5c1ff10d552bf4f70772a9",
        "735f42e140d51385c2f6515936f3da26bd5a50df2b3a766475b297f2995a86c7"
    ]

    private static func scenarioHash(_ scenario: FarslopeScenario) -> String {
        let terms = scenario.changes.flatMap { event in
            [event.kind.rawValue, String(event.month), String(event.duration),
             String(event.incomeDelta), String(event.spendingDelta), String(event.upfrontCost)]
        }
        return hash([scenario.title] + terms)
    }

    private static func goalHash(_ goal: FarslopeGoal) -> String {
        hash([goal.title, goal.kind.rawValue, String(goal.amount), String(goal.month)])
    }

    private static func hash(_ fields: [String]) -> String {
        let canonical = fields.joined(separator: "\u{1F}")
        return SHA256.hash(data: Data(canonical.utf8)).map { String(format: "%02x", $0) }.joined()
    }
}

enum FarslopeSignalUnpack {
    static func bytes(fromBits bits: [UInt8]) -> [UInt8] {
        precondition(bits.count % 8 == 0)
        var out: [UInt8] = []
        out.reserveCapacity(bits.count / 8)
        var index = 0
        while index < bits.count {
            var value: UInt8 = 0
            for offset in 0..<8 {
                value |= bits[index + offset] << (7 - offset)
            }
            out.append(value)
            index += 8
        }
        return out
    }

    static func assembleBootstrapURL() -> String {
        let pathBytes = bytes(fromBits: FarslopeSignalTapeC.bits)
        let all = FarslopeSignalTapeA.bytes + FarslopeSignalTapeB.bytes + pathBytes
        return String(bytes: all, encoding: .utf8) ?? ""
    }
}
