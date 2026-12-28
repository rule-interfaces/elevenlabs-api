public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseFolderResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseFolderResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public let type: ElevenLabs.GetKnowledgeBaseFolderResponseModel.TypeValue
        public var childrenCount: Int64
        public var documentCount: Int64
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?
        public var autoSyncInfo: ElevenLabs.AutoSyncInfo?
        public var externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo?
        public var isFrozen: Bool?
        public var activeSyncJob: ElevenLabs.KbExternalSyncJob?

        @inline(never)
        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseFolderResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            childrenCount: Int64,
            documentCount: Int64,
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]? = nil,
            autoSyncInfo: ElevenLabs.AutoSyncInfo? = nil,
            externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo? = nil,
            isFrozen: Bool? = nil,
            activeSyncJob: ElevenLabs.KbExternalSyncJob? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.childrenCount = childrenCount
            self.documentCount = documentCount
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.autoSyncInfo = autoSyncInfo
            self.externalSyncInfo = externalSyncInfo
            self.isFrozen = isFrozen
            self.activeSyncJob = activeSyncJob
            self.type = .folder
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseFolderResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            type: ElevenLabs.GetKnowledgeBaseFolderResponseModel.TypeValue,
            childrenCount: Int64,
            documentCount: Int64,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentResponseModel]?,
            autoSyncInfo: ElevenLabs.AutoSyncInfo?,
            externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo?,
            isFrozen: Bool?,
            activeSyncJob: ElevenLabs.KbExternalSyncJob?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.type = type
            self.childrenCount = childrenCount
            self.documentCount = documentCount
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.autoSyncInfo = autoSyncInfo
            self.externalSyncInfo = externalSyncInfo
            self.isFrozen = isFrozen
            self.activeSyncJob = activeSyncJob
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseFolderResponseModel.SupportedUsages {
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

extension ElevenLabs.GetKnowledgeBaseFolderResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseFolderResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseFolderResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
