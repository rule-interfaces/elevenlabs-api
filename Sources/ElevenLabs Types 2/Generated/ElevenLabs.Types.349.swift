import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.VoiceSchema.TypeValue.voice)
        public let type: ElevenLabs.VoiceSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .voice
        }

        private init(type: ElevenLabs.VoiceSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.VoiceSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.VoiceSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voice
    }
}
