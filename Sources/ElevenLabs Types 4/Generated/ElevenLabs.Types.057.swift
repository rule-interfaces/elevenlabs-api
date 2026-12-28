import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowEndNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowEndNodeModelInput.TypeValue.end)
        public let type: ElevenLabs.WorkflowEndNodeModelInput.TypeValue
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var outcome: ElevenLabs.WorkflowEndNodeModelInput.Outcome?

        public init(label: String? = nil, position: ElevenLabs.PositionInput? = nil, edgeOrder: [String]? = nil, outcome: ElevenLabs.WorkflowEndNodeModelInput.Outcome? = nil) {
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.outcome = outcome
            self.type = .end
        }

        private init(
            type: ElevenLabs.WorkflowEndNodeModelInput.TypeValue,
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?,
            outcome: ElevenLabs.WorkflowEndNodeModelInput.Outcome?
        ) {
            self.type = type
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.outcome = outcome
        }
    }
}

extension ElevenLabs.WorkflowEndNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowEndNodeModelInput.Outcome {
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

extension ElevenLabs.WorkflowEndNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case end
    }
}

extension ElevenLabs.WorkflowEndNodeModelInput {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}
