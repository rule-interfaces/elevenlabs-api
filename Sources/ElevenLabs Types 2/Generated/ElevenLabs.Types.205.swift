import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowResultConditionModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowResultConditionModelInput.TypeValue.result)
        public let type: ElevenLabs.WorkflowResultConditionModelInput.TypeValue
        public var successful: Bool
        public var label: String?

        public init(successful: Bool, label: String? = nil) {
            self.successful = successful
            self.label = label
            self.type = .result
        }

        private init(type: ElevenLabs.WorkflowResultConditionModelInput.TypeValue, successful: Bool, label: String?) {
            self.type = type
            self.successful = successful
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowResultConditionModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowResultConditionModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case result
    }
}
