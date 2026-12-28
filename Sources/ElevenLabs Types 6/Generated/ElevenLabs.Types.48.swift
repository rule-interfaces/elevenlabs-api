import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateStateNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowUpdateStateNodeModelInput.TypeValue.updateState)
        public let type: ElevenLabs.WorkflowUpdateStateNodeModelInput.TypeValue
        public var updates: [ElevenLabs.WorkflowStateUpdateInput]
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?

        public init(updates: [ElevenLabs.WorkflowStateUpdateInput], label: String? = nil, position: ElevenLabs.PositionInput? = nil, edgeOrder: [String]? = nil) {
            self.updates = updates
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.type = .updateState
        }

        private init(
            type: ElevenLabs.WorkflowUpdateStateNodeModelInput.TypeValue,
            updates: [ElevenLabs.WorkflowStateUpdateInput],
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?
        ) {
            self.type = type
            self.updates = updates
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
        }
    }
}

extension ElevenLabs.WorkflowUpdateStateNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowUpdateStateNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateState = "update_state"
    }
}
