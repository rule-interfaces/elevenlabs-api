public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioInputTranscription: Hashable, Sendable, JSON.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}
