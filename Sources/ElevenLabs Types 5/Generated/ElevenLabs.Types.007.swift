public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterWithContentResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapterId: String
        public var name: String
        public var canBeDownloaded: Bool
        public var state: ElevenLabs.ChapterWithContentResponseModel.State
        public var content: ElevenLabs.ChapterContentResponseModel
        public var lastConversionDateUnix: Int64?
        public var conversionProgress: Double?
        public var hasVideo: Bool?
        public var hasVisualContent: Bool?
        public var voiceIds: [String]?
        public var statistics: ElevenLabs.ChapterStatisticsResponseModel?
        public var lastConversionError: String?

        public init(
            chapterId: String,
            name: String,
            canBeDownloaded: Bool,
            state: ElevenLabs.ChapterWithContentResponseModel.State,
            content: ElevenLabs.ChapterContentResponseModel,
            lastConversionDateUnix: Int64? = nil,
            conversionProgress: Double? = nil,
            hasVideo: Bool? = nil,
            hasVisualContent: Bool? = nil,
            voiceIds: [String]? = nil,
            statistics: ElevenLabs.ChapterStatisticsResponseModel? = nil,
            lastConversionError: String? = nil
        ) {
            self.chapterId = chapterId
            self.name = name
            self.canBeDownloaded = canBeDownloaded
            self.state = state
            self.content = content
            self.lastConversionDateUnix = lastConversionDateUnix
            self.conversionProgress = conversionProgress
            self.hasVideo = hasVideo
            self.hasVisualContent = hasVisualContent
            self.voiceIds = voiceIds
            self.statistics = statistics
            self.lastConversionError = lastConversionError
        }
    }
}

extension ElevenLabs.ChapterWithContentResponseModel.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "converting": .converting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .converting: "converting"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ChapterWithContentResponseModel {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case converting
        case other(String)
    }
}
