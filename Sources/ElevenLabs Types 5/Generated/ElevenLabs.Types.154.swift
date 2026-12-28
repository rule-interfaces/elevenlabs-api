public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowToolNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var tools: [ElevenLabs.WorkflowToolLocator]
        public var label: String?

        public init(position: ElevenLabs.PositionOutput, edgeOrder: [String], tools: [ElevenLabs.WorkflowToolLocator], label: String? = nil) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.tools = tools
            self.label = label
            self.type = .tool
        }

        private init(type: ElevenLabs.WorkflowToolNodeModelOutput.TypeValue, position: ElevenLabs.PositionOutput, edgeOrder: [String], tools: [ElevenLabs.WorkflowToolLocator], label: String?) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.tools = tools
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowToolNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowToolNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}
