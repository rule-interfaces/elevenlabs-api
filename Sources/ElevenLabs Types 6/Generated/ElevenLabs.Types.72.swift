public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdateStateNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowUpdateStateNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var updates: [ElevenLabs.WorkflowStateUpdateOutput]
        public var label: String?

        public init(position: ElevenLabs.PositionOutput, edgeOrder: [String], updates: [ElevenLabs.WorkflowStateUpdateOutput], label: String? = nil) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.updates = updates
            self.label = label
            self.type = .updateState
        }

        private init(
            type: ElevenLabs.WorkflowUpdateStateNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            updates: [ElevenLabs.WorkflowStateUpdateOutput],
            label: String?
        ) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.updates = updates
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowUpdateStateNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowUpdateStateNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateState = "update_state"
    }
}
