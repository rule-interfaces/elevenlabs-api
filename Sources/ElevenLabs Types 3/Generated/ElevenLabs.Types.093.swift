public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseSummaryFolderResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.DependentAgents]
        public let type: ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.TypeValue
        public var childrenCount: Int64
        public var documentCount: Int64
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?
        public var autoSyncInfo: ElevenLabs.AutoSyncInfo?
        public var externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo?
        public var isFrozen: Bool?

        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.DependentAgents],
            childrenCount: Int64,
            documentCount: Int64,
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]? = nil,
            autoSyncInfo: ElevenLabs.AutoSyncInfo? = nil,
            externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo? = nil,
            isFrozen: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.dependentAgents = dependentAgents
            self.childrenCount = childrenCount
            self.documentCount = documentCount
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.autoSyncInfo = autoSyncInfo
            self.externalSyncInfo = externalSyncInfo
            self.isFrozen = isFrozen
            self.type = .folder
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.DependentAgents],
            type: ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.TypeValue,
            childrenCount: Int64,
            documentCount: Int64,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?,
            autoSyncInfo: ElevenLabs.AutoSyncInfo?,
            externalSyncInfo: ElevenLabs.ExternalFolderSyncInfo?,
            isFrozen: Bool?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.dependentAgents = dependentAgents
            self.type = type
            self.childrenCount = childrenCount
            self.documentCount = documentCount
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.autoSyncInfo = autoSyncInfo
            self.externalSyncInfo = externalSyncInfo
            self.isFrozen = isFrozen
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.SupportedUsages {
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

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.DependentAgents {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("available") { return .dependentAvailableAgentIdentifier(try ElevenLabs.DependentAvailableAgentIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unknown") { return .dependentUnknownAgentIdentifier(try ElevenLabs.DependentUnknownAgentIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dependentAvailableAgentIdentifier(let value): try ElevenLabs.DependentAvailableAgentIdentifier.coder.json(value)
                case .dependentUnknownAgentIdentifier(let value): try ElevenLabs.DependentUnknownAgentIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel {
    public enum DependentAgents: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
