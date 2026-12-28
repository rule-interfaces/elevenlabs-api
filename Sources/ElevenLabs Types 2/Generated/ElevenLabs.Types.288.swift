public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowLLMConditionModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowLLMConditionModelOutput.TypeValue
        public var condition: String
        public var label: String?

        public init(condition: String, label: String? = nil) {
            self.condition = condition
            self.label = label
            self.type = .llm
        }

        private init(type: ElevenLabs.WorkflowLLMConditionModelOutput.TypeValue, condition: String, label: String?) {
            self.type = type
            self.condition = condition
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowLLMConditionModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowLLMConditionModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
