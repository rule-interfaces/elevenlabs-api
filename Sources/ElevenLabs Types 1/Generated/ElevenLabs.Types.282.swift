import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndCallTriggerAction: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndCallTriggerAction.TypeValue.endCall)
        public let type: ElevenLabs.EndCallTriggerAction.TypeValue

        public init() {
            self.type = .endCall
        }

        private init(type: ElevenLabs.EndCallTriggerAction.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.EndCallTriggerAction.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.EndCallTriggerAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endCall = "end_call"
    }
}
