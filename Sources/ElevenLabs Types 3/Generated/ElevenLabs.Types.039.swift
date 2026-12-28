public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseFileResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseFileResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public let type: ElevenLabs.GetKnowledgeBaseFileResponseModel.TypeValue
        public var extractedInnerHtml: String
        public var filename: String
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?
        public var contentFormat: ElevenLabs.GetKnowledgeBaseFileResponseModel.ContentFormat?
        public var externalSyncInfo: ElevenLabs.ExternalFileSyncInfo?
        public var autoSyncInfo: ElevenLabs.AutoSyncInfo?
        public var refreshStatus: ElevenLabs.FileRefreshStatus?
        public var isFrozen: Bool?

        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseFileResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            extractedInnerHtml: String,
            filename: String,
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]? = nil,
            contentFormat: ElevenLabs.GetKnowledgeBaseFileResponseModel.ContentFormat? = nil,
            externalSyncInfo: ElevenLabs.ExternalFileSyncInfo? = nil,
            autoSyncInfo: ElevenLabs.AutoSyncInfo? = nil,
            refreshStatus: ElevenLabs.FileRefreshStatus? = nil,
            isFrozen: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.extractedInnerHtml = extractedInnerHtml
            self.filename = filename
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
            self.externalSyncInfo = externalSyncInfo
            self.autoSyncInfo = autoSyncInfo
            self.refreshStatus = refreshStatus
            self.isFrozen = isFrozen
            self.type = .file
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseFileResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            type: ElevenLabs.GetKnowledgeBaseFileResponseModel.TypeValue,
            extractedInnerHtml: String,
            filename: String,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?,
            contentFormat: ElevenLabs.GetKnowledgeBaseFileResponseModel.ContentFormat?,
            externalSyncInfo: ElevenLabs.ExternalFileSyncInfo?,
            autoSyncInfo: ElevenLabs.AutoSyncInfo?,
            refreshStatus: ElevenLabs.FileRefreshStatus?,
            isFrozen: Bool?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.type = type
            self.extractedInnerHtml = extractedInnerHtml
            self.filename = filename
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
            self.externalSyncInfo = externalSyncInfo
            self.autoSyncInfo = autoSyncInfo
            self.refreshStatus = refreshStatus
            self.isFrozen = isFrozen
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseFileResponseModel.SupportedUsages {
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

extension ElevenLabs.GetKnowledgeBaseFileResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseFileResponseModel.ContentFormat {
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

extension ElevenLabs.GetKnowledgeBaseFileResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseFileResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension ElevenLabs.GetKnowledgeBaseFileResponseModel {
    public enum ContentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case other(String)
    }
}
