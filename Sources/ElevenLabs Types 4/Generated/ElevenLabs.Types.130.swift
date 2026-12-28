public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStartNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowStartNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var label: String?

        public init(position: ElevenLabs.PositionOutput, edgeOrder: [String], label: String? = nil) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.label = label
            self.type = .start
        }

        private init(type: ElevenLabs.WorkflowStartNodeModelOutput.TypeValue, position: ElevenLabs.PositionOutput, edgeOrder: [String], label: String?) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowStartNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStartNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}
