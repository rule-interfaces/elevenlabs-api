public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceStatisticsResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectVoiceRefId: String
        public var charactersUnconverted: Int64
        public var charactersConverted: Int64
        public var voiceId: String
        public var creditsNeededToConvert: Int64?

        public init(projectVoiceRefId: String, charactersUnconverted: Int64, charactersConverted: Int64, voiceId: String, creditsNeededToConvert: Int64? = nil) {
            self.projectVoiceRefId = projectVoiceRefId
            self.charactersUnconverted = charactersUnconverted
            self.charactersConverted = charactersConverted
            self.voiceId = voiceId
            self.creditsNeededToConvert = creditsNeededToConvert
        }
    }
}
