import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowToolNodeModelInput.TypeValue.tool)
        public let type: ElevenLabs.WorkflowToolNodeModelInput.TypeValue
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var tools: [ElevenLabs.WorkflowToolLocator]?

        public init(label: String? = nil, position: ElevenLabs.PositionInput? = nil, edgeOrder: [String]? = nil, tools: [ElevenLabs.WorkflowToolLocator]? = nil) {
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.tools = tools
            self.type = .tool
        }

        private init(type: ElevenLabs.WorkflowToolNodeModelInput.TypeValue, label: String?, position: ElevenLabs.PositionInput?, edgeOrder: [String]?, tools: [ElevenLabs.WorkflowToolLocator]?) {
            self.type = type
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.tools = tools
        }
    }
}

extension ElevenLabs.WorkflowToolNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}
