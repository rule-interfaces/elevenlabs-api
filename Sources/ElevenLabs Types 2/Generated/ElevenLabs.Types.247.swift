public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceReference: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.VoiceReference.TypeValue
        public var voiceId: String

        public init(voiceId: String) {
            self.voiceId = voiceId
            self.type = .voice
        }

        private init(type: ElevenLabs.VoiceReference.TypeValue, voiceId: String) {
            self.type = type
            self.voiceId = voiceId
        }
    }
}

extension ElevenLabs.VoiceReference.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.VoiceReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voice
    }
}
