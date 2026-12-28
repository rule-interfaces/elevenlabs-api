import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddVoiceIVCResponseModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var requiresVerification: Bool
        public var libraryVoiceMatch: ElevenLabs.LibraryVoiceMatchResponseModel?

        public init(voiceId: String, requiresVerification: Bool, libraryVoiceMatch: ElevenLabs.LibraryVoiceMatchResponseModel? = nil) {
            self.voiceId = voiceId
            self.requiresVerification = requiresVerification
            self.libraryVoiceMatch = libraryVoiceMatch
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSamplePreviewResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("audio_base_64")
        public var audioBase64: String
        public var voiceId: String
        public var sampleId: String
        public var mediaType: String
        public var durationSecs: Double?

        public init(audioBase64: String, voiceId: String, sampleId: String, mediaType: String, durationSecs: Double? = nil) {
            self.audioBase64 = audioBase64
            self.voiceId = voiceId
            self.sampleId = sampleId
            self.mediaType = mediaType
            self.durationSecs = durationSecs
        }
    }
}
