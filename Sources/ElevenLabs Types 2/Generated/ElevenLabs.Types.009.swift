public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioWithTimestampsResponseModel: Hashable, Sendable, JSON.Coded {
        public var audioBase64: String
        public var alignment: ElevenLabs.CharacterAlignmentResponseModel?
        public var normalizedAlignment: ElevenLabs.CharacterAlignmentResponseModel?

        public init(audioBase64: String, alignment: ElevenLabs.CharacterAlignmentResponseModel? = nil, normalizedAlignment: ElevenLabs.CharacterAlignmentResponseModel? = nil) {
            self.audioBase64 = audioBase64
            self.alignment = alignment
            self.normalizedAlignment = normalizedAlignment
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToDialogueSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var stability: Double?
        public var similarity: Double?
        public var cloneStrength: Double?

        public init(stability: Double? = nil, similarity: Double? = nil, cloneStrength: Double? = nil) {
            self.stability = stability
            self.similarity = similarity
            self.cloneStrength = cloneStrength
        }
    }
}
