public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseSummaryTextResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel
        public var supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.SupportedUsages]
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.DependentAgents]
        public let type: ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.TypeValue
        public var folderParentId: String?
        public var chunkingOverride: ElevenLabs.ChunkingOverride?
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?

        public init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.DependentAgents],
            folderParentId: String? = nil,
            chunkingOverride: ElevenLabs.ChunkingOverride? = nil,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]? = nil
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.dependentAgents = dependentAgents
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
            self.type = .text
        }

        private init(
            id: String,
            name: String,
            metadata: ElevenLabs.KnowledgeBaseDocumentMetadataResponseModel,
            supportedUsages: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.SupportedUsages],
            accessInfo: ElevenLabs.ResourceAccessInfo,
            dependentAgents: [ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.DependentAgents],
            type: ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.TypeValue,
            folderParentId: String?,
            chunkingOverride: ElevenLabs.ChunkingOverride?,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?
        ) {
            self.id = id
            self.name = name
            self.metadata = metadata
            self.supportedUsages = supportedUsages
            self.accessInfo = accessInfo
            self.dependentAgents = dependentAgents
            self.type = type
            self.folderParentId = folderParentId
            self.chunkingOverride = chunkingOverride
            self.folderPath = folderPath
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.SupportedUsages {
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

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.DependentAgents {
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

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel {
    public enum SupportedUsages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case auto
        case other(String)
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel {
    public enum DependentAgents: Hashable, Sendable, JSON.Coded {
        indirect case dependentAvailableAgentIdentifier(ElevenLabs.DependentAvailableAgentIdentifier)
        indirect case dependentUnknownAgentIdentifier(ElevenLabs.DependentUnknownAgentIdentifier)
        case other(JSON)
    }
}

extension ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
