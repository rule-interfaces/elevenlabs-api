import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryTriggerAction: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.RetryTriggerAction.TypeValue.retry)
        public let type: ElevenLabs.RetryTriggerAction.TypeValue
        public var feedback: String?

        public init(feedback: String? = nil) {
            self.feedback = feedback
            self.type = .retry
        }

        private init(type: ElevenLabs.RetryTriggerAction.TypeValue, feedback: String?) {
            self.type = type
            self.feedback = feedback
        }
    }
}

extension ElevenLabs.RetryTriggerAction.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.RetryTriggerAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retry
    }
}
