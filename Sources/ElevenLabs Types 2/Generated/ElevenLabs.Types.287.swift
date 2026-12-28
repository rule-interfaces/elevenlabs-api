public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUnconditionalModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowUnconditionalModelOutput.TypeValue
        public var label: String?

        public init(label: String? = nil) {
            self.label = label
            self.type = .unconditional
        }

        private init(type: ElevenLabs.WorkflowUnconditionalModelOutput.TypeValue, label: String?) {
            self.type = type
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowUnconditionalModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowUnconditionalModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unconditional
    }
}
