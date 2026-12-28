public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElevenFlashV25VoiceSettings: Hashable, Sendable, JSON.Coded {
        public var stability: Double?
        public var similarityBoost: Double?
        public var speed: Double?

        public init(stability: Double? = nil, similarityBoost: Double? = nil, speed: Double? = nil) {
            self.stability = stability
            self.similarityBoost = similarityBoost
            self.speed = speed
        }
    }
}
