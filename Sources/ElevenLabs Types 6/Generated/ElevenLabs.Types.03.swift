public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectExtendedResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var name: String
        public var createDateUnix: Int64
        public var defaultTitleVoiceRefId: String
        public var defaultParagraphVoiceRefId: String
        public var defaultModelId: String
        public var canBeDownloaded: Bool
        public var volumeNormalization: Bool
        public var state: ElevenLabs.ProjectExtendedResponseModel.State
        public var accessLevel: ElevenLabs.ProjectExtendedResponseModel.AccessLevel
        public var qualityCheckOn: Bool
        public var qualityCheckOnWhenBulkConvert: Bool
        public var qualityPreset: ElevenLabs.ProjectExtendedResponseModel.QualityPreset
        public var chapters: [ElevenLabs.ChapterResponseModel]
        public var pronunciationDictionaryVersions: [ElevenLabs.PronunciationDictionaryVersionResponseModel]
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryLocatorResponseModel]
        public var applyTextNormalization: ElevenLabs.ProjectExtendedResponseModel.ApplyTextNormalization
        public var assets: [ElevenLabs.ProjectExtendedResponseModel.Assets]
        public var voices: [ElevenLabs.ProjectVoiceResponseModel]
        public var defaultTitleVoiceId: String
        public var defaultParagraphVoiceId: String
        public var createdByUserId: String?
        public var lastConversionDateUnix: Int64?
        public var title: String?
        public var author: String?
        public var description: String?
        public var genres: [String]?
        public var coverImageUrl: String?
        public var targetAudience: ElevenLabs.ProjectExtendedResponseModel.TargetAudience?
        public var language: String?
        public var contentType: String?
        public var originalPublicationDate: String?
        public var matureContent: Bool?
        public var isbnNumber: String?
        public var fiction: ElevenLabs.ProjectExtendedResponseModel.Fiction?
        public var creationMeta: ElevenLabs.ProjectCreationMetaResponseModel?
        public var sourceType: ElevenLabs.ProjectExtendedResponseModel.SourceType?
        public var chaptersEnabled: Bool?
        public var captionsEnabled: Bool?
        public var captionStyle: ElevenLabs.CaptionStyleModel?
        public var captionStyleTemplateOverrides: [String: ElevenLabs.CaptionStyleModel]?
        public var publicShareId: String?
        public var aspectRatio: ElevenLabs.ProjectExtendedResponseModel.AspectRatio?
        public var agentSettings: ElevenLabs.StudioAgentSettingsModel?
        public var experimental: JSON?
        public var baseVoices: [ElevenLabs.VoiceResponseModel]?
        public var publishingRead: ElevenLabs.DirectPublishingReadResponseModel?

        @inline(never)
        public init(
            projectId: String,
            name: String,
            createDateUnix: Int64,
            defaultTitleVoiceRefId: String,
            defaultParagraphVoiceRefId: String,
            defaultModelId: String,
            canBeDownloaded: Bool,
            volumeNormalization: Bool,
            state: ElevenLabs.ProjectExtendedResponseModel.State,
            accessLevel: ElevenLabs.ProjectExtendedResponseModel.AccessLevel,
            qualityCheckOn: Bool,
            qualityCheckOnWhenBulkConvert: Bool,
            qualityPreset: ElevenLabs.ProjectExtendedResponseModel.QualityPreset,
            chapters: [ElevenLabs.ChapterResponseModel],
            pronunciationDictionaryVersions: [ElevenLabs.PronunciationDictionaryVersionResponseModel],
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryLocatorResponseModel],
            applyTextNormalization: ElevenLabs.ProjectExtendedResponseModel.ApplyTextNormalization,
            assets: [ElevenLabs.ProjectExtendedResponseModel.Assets],
            voices: [ElevenLabs.ProjectVoiceResponseModel],
            defaultTitleVoiceId: String,
            defaultParagraphVoiceId: String,
            createdByUserId: String? = nil,
            lastConversionDateUnix: Int64? = nil,
            title: String? = nil,
            author: String? = nil,
            description: String? = nil,
            genres: [String]? = nil,
            coverImageUrl: String? = nil,
            targetAudience: ElevenLabs.ProjectExtendedResponseModel.TargetAudience? = nil,
            language: String? = nil,
            contentType: String? = nil,
            originalPublicationDate: String? = nil,
            matureContent: Bool? = nil,
            isbnNumber: String? = nil,
            fiction: ElevenLabs.ProjectExtendedResponseModel.Fiction? = nil,
            creationMeta: ElevenLabs.ProjectCreationMetaResponseModel? = nil,
            sourceType: ElevenLabs.ProjectExtendedResponseModel.SourceType? = nil,
            chaptersEnabled: Bool? = nil,
            captionsEnabled: Bool? = nil,
            captionStyle: ElevenLabs.CaptionStyleModel? = nil,
            captionStyleTemplateOverrides: [String: ElevenLabs.CaptionStyleModel]? = nil,
            publicShareId: String? = nil,
            aspectRatio: ElevenLabs.ProjectExtendedResponseModel.AspectRatio? = nil,
            agentSettings: ElevenLabs.StudioAgentSettingsModel? = nil,
            experimental: JSON? = nil,
            baseVoices: [ElevenLabs.VoiceResponseModel]? = nil,
            publishingRead: ElevenLabs.DirectPublishingReadResponseModel? = nil
        ) {
            self.projectId = projectId
            self.name = name
            self.createDateUnix = createDateUnix
            self.defaultTitleVoiceRefId = defaultTitleVoiceRefId
            self.defaultParagraphVoiceRefId = defaultParagraphVoiceRefId
            self.defaultModelId = defaultModelId
            self.canBeDownloaded = canBeDownloaded
            self.volumeNormalization = volumeNormalization
            self.state = state
            self.accessLevel = accessLevel
            self.qualityCheckOn = qualityCheckOn
            self.qualityCheckOnWhenBulkConvert = qualityCheckOnWhenBulkConvert
            self.qualityPreset = qualityPreset
            self.chapters = chapters
            self.pronunciationDictionaryVersions = pronunciationDictionaryVersions
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.applyTextNormalization = applyTextNormalization
            self.assets = assets
            self.voices = voices
            self.defaultTitleVoiceId = defaultTitleVoiceId
            self.defaultParagraphVoiceId = defaultParagraphVoiceId
            self.createdByUserId = createdByUserId
            self.lastConversionDateUnix = lastConversionDateUnix
            self.title = title
            self.author = author
            self.description = description
            self.genres = genres
            self.coverImageUrl = coverImageUrl
            self.targetAudience = targetAudience
            self.language = language
            self.contentType = contentType
            self.originalPublicationDate = originalPublicationDate
            self.matureContent = matureContent
            self.isbnNumber = isbnNumber
            self.fiction = fiction
            self.creationMeta = creationMeta
            self.sourceType = sourceType
            self.chaptersEnabled = chaptersEnabled
            self.captionsEnabled = captionsEnabled
            self.captionStyle = captionStyle
            self.captionStyleTemplateOverrides = captionStyleTemplateOverrides
            self.publicShareId = publicShareId
            self.aspectRatio = aspectRatio
            self.agentSettings = agentSettings
            self.experimental = experimental
            self.baseVoices = baseVoices
            self.publishingRead = publishingRead
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.TargetAudience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "children": .children
            case "young adult": .youngAdult
            case "adult": .adult
            case "all ages": .allAges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .children: "children"
        case .youngAdult: "young adult"
        case .adult: "adult"
        case .allAges: "all ages"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "creating": .creating
            case "default": .`default`
            case "converting": .converting
            case "in_queue": .inQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "creating"
        case .`default`: "default"
        case .converting: "converting"
        case .inQueue: "in_queue"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.AccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.Fiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fiction": .fiction
            case "non-fiction": .nonFiction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiction: "fiction"
        case .nonFiction: "non-fiction"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blank": .blank
            case "book": .book
            case "article": .article
            case "genfm": .genfm
            case "video": .video
            case "screenplay": .screenplay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blank: "blank"
        case .book: "book"
        case .article: "article"
        case .genfm: "genfm"
        case .video: "video"
        case .screenplay: "screenplay"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "16:9": ._169
            case "9:16": ._916
            case "4:5": ._45
            case "1:1": ._11
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._169: "16:9"
        case ._916: "9:16"
        case ._45: "4:5"
        case ._11: "1:1"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.QualityPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "high": .high
            case "ultra": .ultra
            case "ultra_lossless": .ultraLossless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .high: "high"
        case .ultra: "ultra"
        case .ultraLossless: "ultra_lossless"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.ApplyTextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "on": .on
            case "off": .off
            case "apply_english": .applyEnglish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .on: "on"
        case .off: "off"
        case .applyEnglish: "apply_english"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ProjectExtendedResponseModel.Assets {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image") && json["source"] == .string("upload") {
                    return .projectImageResponseModel(try ElevenLabs.ProjectImageResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("video") { return .projectVideoResponseModel(try ElevenLabs.ProjectVideoResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio") { return .projectExternalAudioResponseModel(try ElevenLabs.ProjectExternalAudioResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projectVideoResponseModel(let value): try ElevenLabs.ProjectVideoResponseModel.coder.json(value)
                case .projectExternalAudioResponseModel(let value): try ElevenLabs.ProjectExternalAudioResponseModel.coder.json(value)
                case .projectImageResponseModel(let value): try ElevenLabs.ProjectImageResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum TargetAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case children
        case youngAdult
        case adult
        case allAges
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case `default`
        case converting
        case inQueue
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum Fiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiction
        case nonFiction
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blank
        case book
        case article
        case genfm
        case video
        case screenplay
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _169
        case _916
        case _45
        case _11
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum QualityPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case high
        case ultra
        case ultraLossless
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case applyEnglish
        case other(String)
    }
}

extension ElevenLabs.ProjectExtendedResponseModel {
    public enum Assets: Hashable, Sendable, JSON.Coded {
        indirect case projectVideoResponseModel(ElevenLabs.ProjectVideoResponseModel)
        indirect case projectExternalAudioResponseModel(ElevenLabs.ProjectExternalAudioResponseModel)
        indirect case projectImageResponseModel(ElevenLabs.ProjectImageResponseModel)
        case other(JSON)
    }
}
