public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TtsVoiceSettings: Hashable, Sendable, JSON.Coded {
        public var stability: Double?
        public var similarityBoost: Double?
        public var style: Double?
        public var useSpeakerBoost: Bool?
        public var speed: Double?

        public init(stability: Double? = nil, similarityBoost: Double? = nil, style: Double? = nil, useSpeakerBoost: Bool? = nil, speed: Double? = nil) {
            self.stability = stability
            self.similarityBoost = similarityBoost
            self.style = style
            self.useSpeakerBoost = useSpeakerBoost
            self.speed = speed
        }
    }
}
