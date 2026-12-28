public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var name: String
        public var createDateUnix: Int64
        public var defaultTitleVoiceRefId: String
        public var defaultParagraphVoiceRefId: String
        public var defaultModelId: String
        public var canBeDownloaded: Bool
        public var volumeNormalization: Bool
        public var state: ElevenLabs.ProjectResponseModel.State
        public var accessLevel: ElevenLabs.ProjectResponseModel.AccessLevel
        public var qualityCheckOn: Bool
        public var qualityCheckOnWhenBulkConvert: Bool
        public var defaultTitleVoiceId: String
        public var defaultParagraphVoiceId: String
        public var createdByUserId: String?
        public var lastConversionDateUnix: Int64?
        public var title: String?
        public var author: String?
        public var description: String?
        public var genres: [String]?
        public var coverImageUrl: String?
        public var targetAudience: ElevenLabs.ProjectResponseModel.TargetAudience?
        public var language: String?
        public var contentType: String?
        public var originalPublicationDate: String?
        public var matureContent: Bool?
        public var isbnNumber: String?
        public var fiction: ElevenLabs.ProjectResponseModel.Fiction?
        public var creationMeta: ElevenLabs.ProjectCreationMetaResponseModel?
        public var sourceType: ElevenLabs.ProjectResponseModel.SourceType?
        public var chaptersEnabled: Bool?
        public var captionsEnabled: Bool?
        public var captionStyle: ElevenLabs.CaptionStyleModel?
        public var captionStyleTemplateOverrides: [String: ElevenLabs.CaptionStyleModel]?
        public var publicShareId: String?
        public var aspectRatio: ElevenLabs.ProjectResponseModel.AspectRatio?
        public var agentSettings: ElevenLabs.StudioAgentSettingsModel?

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
            state: ElevenLabs.ProjectResponseModel.State,
            accessLevel: ElevenLabs.ProjectResponseModel.AccessLevel,
            qualityCheckOn: Bool,
            qualityCheckOnWhenBulkConvert: Bool,
            defaultTitleVoiceId: String,
            defaultParagraphVoiceId: String,
            createdByUserId: String? = nil,
            lastConversionDateUnix: Int64? = nil,
            title: String? = nil,
            author: String? = nil,
            description: String? = nil,
            genres: [String]? = nil,
            coverImageUrl: String? = nil,
            targetAudience: ElevenLabs.ProjectResponseModel.TargetAudience? = nil,
            language: String? = nil,
            contentType: String? = nil,
            originalPublicationDate: String? = nil,
            matureContent: Bool? = nil,
            isbnNumber: String? = nil,
            fiction: ElevenLabs.ProjectResponseModel.Fiction? = nil,
            creationMeta: ElevenLabs.ProjectCreationMetaResponseModel? = nil,
            sourceType: ElevenLabs.ProjectResponseModel.SourceType? = nil,
            chaptersEnabled: Bool? = nil,
            captionsEnabled: Bool? = nil,
            captionStyle: ElevenLabs.CaptionStyleModel? = nil,
            captionStyleTemplateOverrides: [String: ElevenLabs.CaptionStyleModel]? = nil,
            publicShareId: String? = nil,
            aspectRatio: ElevenLabs.ProjectResponseModel.AspectRatio? = nil,
            agentSettings: ElevenLabs.StudioAgentSettingsModel? = nil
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
        }
    }
}

extension ElevenLabs.ProjectResponseModel.TargetAudience {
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

extension ElevenLabs.ProjectResponseModel.State {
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

extension ElevenLabs.ProjectResponseModel.AccessLevel {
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

extension ElevenLabs.ProjectResponseModel.Fiction {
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

extension ElevenLabs.ProjectResponseModel.SourceType {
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

extension ElevenLabs.ProjectResponseModel.AspectRatio {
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

extension ElevenLabs.ProjectResponseModel {
    public enum TargetAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case children
        case youngAdult
        case adult
        case allAges
        case other(String)
    }
}

extension ElevenLabs.ProjectResponseModel {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case `default`
        case converting
        case inQueue
        case other(String)
    }
}

extension ElevenLabs.ProjectResponseModel {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabs.ProjectResponseModel {
    public enum Fiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiction
        case nonFiction
        case other(String)
    }
}

extension ElevenLabs.ProjectResponseModel {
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

extension ElevenLabs.ProjectResponseModel {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _169
        case _916
        case _45
        case _11
        case other(String)
    }
}
