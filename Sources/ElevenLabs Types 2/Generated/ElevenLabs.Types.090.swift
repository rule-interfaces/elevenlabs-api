public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterStatisticsResponseModel: Hashable, Sendable, JSON.Coded {
        public var charactersUnconverted: Int64
        public var charactersConverted: Int64
        public var paragraphsConverted: Int64
        public var paragraphsUnconverted: Int64
        public var creditsNeededToConvert: Int64?
        public var voiceStatistics: [ElevenLabs.VoiceStatisticsResponseModel]?

        public init(
            charactersUnconverted: Int64,
            charactersConverted: Int64,
            paragraphsConverted: Int64,
            paragraphsUnconverted: Int64,
            creditsNeededToConvert: Int64? = nil,
            voiceStatistics: [ElevenLabs.VoiceStatisticsResponseModel]? = nil
        ) {
            self.charactersUnconverted = charactersUnconverted
            self.charactersConverted = charactersConverted
            self.paragraphsConverted = paragraphsConverted
            self.paragraphsUnconverted = paragraphsUnconverted
            self.creditsNeededToConvert = creditsNeededToConvert
            self.voiceStatistics = voiceStatistics
        }
    }
}
