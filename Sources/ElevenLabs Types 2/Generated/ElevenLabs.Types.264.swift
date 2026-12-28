public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TTSConversationalConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var modelId: Bool?
        public var voiceId: Bool?
        public var supportedVoices: Bool?
        public var stability: Bool?
        public var speed: Bool?
        public var similarityBoost: Bool?
        public var cloneStrength: Bool?
        public var gainDb: Bool?
        public var pronunciationDictionaryLocators: Bool?

        public init(
            modelId: Bool? = nil,
            voiceId: Bool? = nil,
            supportedVoices: Bool? = nil,
            stability: Bool? = nil,
            speed: Bool? = nil,
            similarityBoost: Bool? = nil,
            cloneStrength: Bool? = nil,
            gainDb: Bool? = nil,
            pronunciationDictionaryLocators: Bool? = nil
        ) {
            self.modelId = modelId
            self.voiceId = voiceId
            self.supportedVoices = supportedVoices
            self.stability = stability
            self.speed = speed
            self.similarityBoost = similarityBoost
            self.cloneStrength = cloneStrength
            self.gainDb = gainDb
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
        }
    }
}
