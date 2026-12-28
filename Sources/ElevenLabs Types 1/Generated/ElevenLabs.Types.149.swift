public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlattenedConfigOverrides: Hashable, Sendable, JSON.Coded {
        public var language: String?
        public var firstMessage: String?
        public var prompt: String?
        public var voiceId: String?

        public init(language: String? = nil, firstMessage: String? = nil, prompt: String? = nil, voiceId: String? = nil) {
            self.language = language
            self.firstMessage = firstMessage
            self.prompt = prompt
            self.voiceId = voiceId
        }
    }
}
