import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStartNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowStartNodeModelInput.TypeValue.start)
        public let type: ElevenLabs.WorkflowStartNodeModelInput.TypeValue
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?

        public init(label: String? = nil, position: ElevenLabs.PositionInput? = nil, edgeOrder: [String]? = nil) {
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.type = .start
        }

        private init(type: ElevenLabs.WorkflowStartNodeModelInput.TypeValue, label: String?, position: ElevenLabs.PositionInput?, edgeOrder: [String]?) {
            self.type = type
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
        }
    }
}

extension ElevenLabs.WorkflowStartNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStartNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}
