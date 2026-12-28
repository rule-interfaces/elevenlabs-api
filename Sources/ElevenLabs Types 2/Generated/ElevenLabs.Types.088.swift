import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoicePreviewResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("audio_base_64")
        public var audioBase64: String
        public var generatedVoiceId: String
        public var mediaType: String
        public var durationSecs: Double
        public var language: String?

        public init(audioBase64: String, generatedVoiceId: String, mediaType: String, durationSecs: Double, language: String? = nil) {
            self.audioBase64 = audioBase64
            self.generatedVoiceId = generatedVoiceId
            self.mediaType = mediaType
            self.durationSecs = durationSecs
            self.language = language
        }
    }
}
