import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUnconditionalModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowUnconditionalModelInput.TypeValue.unconditional)
        public let type: ElevenLabs.WorkflowUnconditionalModelInput.TypeValue
        public var label: String?

        public init(label: String? = nil) {
            self.label = label
            self.type = .unconditional
        }

        private init(type: ElevenLabs.WorkflowUnconditionalModelInput.TypeValue, label: String?) {
            self.type = type
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowUnconditionalModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowUnconditionalModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unconditional
    }
}
