public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseTextResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseTextResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public let type: ElevenLabs.GetKnowledgeBaseTextResponseModel.TypeValue
        public var extractedInnerHtml: String
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?
        public var contentFormat: ElevenLabs.GetKnowledgeBaseTextResponseModel.ContentFormat?

        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseTextResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            extractedInnerHtml: String,
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]? = nil,
            contentFormat: ElevenLabs.GetKnowledgeBaseTextResponseModel.ContentFormat? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.extractedInnerHtml = extractedInnerHtml
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
            self.type = .text
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseTextResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            type: ElevenLabs.GetKnowledgeBaseTextResponseModel.TypeValue,
            extractedInnerHtml: String,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?,
            contentFormat: ElevenLabs.GetKnowledgeBaseTextResponseModel.ContentFormat?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.type = type
            self.extractedInnerHtml = extractedInnerHtml
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.contentFormat = contentFormat
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseTextResponseModel.SupportedUsages {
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

extension ElevenLabs.GetKnowledgeBaseTextResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseTextResponseModel.ContentFormat {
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

extension ElevenLabs.GetKnowledgeBaseTextResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseTextResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension ElevenLabs.GetKnowledgeBaseTextResponseModel {
    public enum ContentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case other(String)
    }
}
