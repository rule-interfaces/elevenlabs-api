public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEndNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowEndNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var outcome: ElevenLabs.WorkflowEndNodeModelOutput.Outcome
        public var label: String?

        public init(position: ElevenLabs.PositionOutput, edgeOrder: [String], outcome: ElevenLabs.WorkflowEndNodeModelOutput.Outcome, label: String? = nil) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.outcome = outcome
            self.label = label
            self.type = .end
        }

        private init(
            type: ElevenLabs.WorkflowEndNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            outcome: ElevenLabs.WorkflowEndNodeModelOutput.Outcome,
            label: String?
        ) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.outcome = outcome
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowEndNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowEndNodeModelOutput.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkflowEndNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case end
    }
}

extension ElevenLabs.WorkflowEndNodeModelOutput {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}
