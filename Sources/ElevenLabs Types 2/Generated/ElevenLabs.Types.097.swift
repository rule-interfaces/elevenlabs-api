public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectVoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectVoiceRefId: String
        public var voiceId: String
        public var alias: String
        public var stability: Double
        public var similarityBoost: Double
        public var style: Double
        public var isPinned: Bool
        public var useSpeakerBoost: Bool
        public var volumeGain: Double
        public var speed: Double

        public init(
            projectVoiceRefId: String,
            voiceId: String,
            alias: String,
            stability: Double,
            similarityBoost: Double,
            style: Double,
            isPinned: Bool,
            useSpeakerBoost: Bool,
            volumeGain: Double,
            speed: Double
        ) {
            self.projectVoiceRefId = projectVoiceRefId
            self.voiceId = voiceId
            self.alias = alias
            self.stability = stability
            self.similarityBoost = similarityBoost
            self.style = style
            self.isPinned = isPinned
            self.useSpeakerBoost = useSpeakerBoost
            self.volumeGain = volumeGain
            self.speed = speed
        }
    }
}
