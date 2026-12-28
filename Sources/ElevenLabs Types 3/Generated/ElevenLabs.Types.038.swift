public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseURLResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseURLResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public let type: ElevenLabs.GetKnowledgeBaseURLResponseModel.TypeValue
        public var url: String
        public var extractedInnerHtml: String
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?
        public var contentFormat: ElevenLabs.GetKnowledgeBaseURLResponseModel.ContentFormat?
        public var autoSyncInfo: ElevenLabs.AutoSyncInfo?

        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseURLResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            url: String,
            extractedInnerHtml: String,
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]? = nil,
            contentFormat: ElevenLabs.GetKnowledgeBaseURLResponseModel.ContentFormat? = nil,
            autoSyncInfo: ElevenLabs.AutoSyncInfo? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.url = url
            self.extractedInnerHtml = extractedInnerHtml
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
            self.autoSyncInfo = autoSyncInfo
            self.type = .url
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseURLResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            type: ElevenLabs.GetKnowledgeBaseURLResponseModel.TypeValue,
            url: String,
            extractedInnerHtml: String,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?,
            contentFormat: ElevenLabs.GetKnowledgeBaseURLResponseModel.ContentFormat?,
            autoSyncInfo: ElevenLabs.AutoSyncInfo?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.type = type
            self.url = url
            self.extractedInnerHtml = extractedInnerHtml
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
            self.autoSyncInfo = autoSyncInfo
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel.SupportedUsages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prompt": .prompt
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompt: "prompt"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel.ContentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension ElevenLabs.GetKnowledgeBaseURLResponseModel {
    public enum ContentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case other(String)
    }
}
