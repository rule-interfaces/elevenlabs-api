import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowLLMConditionModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowLLMConditionModelInput.TypeValue.llm)
        public let type: ElevenLabs.WorkflowLLMConditionModelInput.TypeValue
        public var condition: String
        public var label: String?

        public init(condition: String, label: String? = nil) {
            self.condition = condition
            self.label = label
            self.type = .llm
        }

        private init(type: ElevenLabs.WorkflowLLMConditionModelInput.TypeValue, condition: String, label: String?) {
            self.type = type
            self.condition = condition
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowLLMConditionModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowLLMConditionModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
