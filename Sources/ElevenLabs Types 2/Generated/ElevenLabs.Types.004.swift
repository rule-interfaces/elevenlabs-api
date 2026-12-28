public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var stability: Double?
        public var useSpeakerBoost: Bool?
        public var similarityBoost: Double?
        public var style: Double?
        public var speed: Double?
        public var cloneStrength: Double?

        public init(stability: Double? = nil, useSpeakerBoost: Bool? = nil, similarityBoost: Double? = nil, style: Double? = nil, speed: Double? = nil, cloneStrength: Double? = nil) {
            self.stability = stability
            self.useSpeakerBoost = useSpeakerBoost
            self.similarityBoost = similarityBoost
            self.style = style
            self.speed = speed
            self.cloneStrength = cloneStrength
        }
    }
}
