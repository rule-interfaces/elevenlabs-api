public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowResultConditionModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowResultConditionModelOutput.TypeValue
        public var successful: Bool
        public var label: String?

        public init(successful: Bool, label: String? = nil) {
            self.successful = successful
            self.label = label
            self.type = .result
        }

        private init(type: ElevenLabs.WorkflowResultConditionModelOutput.TypeValue, successful: Bool, label: String?) {
            self.type = type
            self.successful = successful
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowResultConditionModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowResultConditionModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case result
    }
}
