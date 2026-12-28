public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetKnowledgeBaseListResponseModel: Hashable, Sendable, JSON.Coded {
        public var documents: [ElevenLabs.GetKnowledgeBaseListResponseModel.Documents]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(documents: [ElevenLabs.GetKnowledgeBaseListResponseModel.Documents], hasMore: Bool, nextCursor: String? = nil) {
            self.documents = documents
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs.GetKnowledgeBaseListResponseModel.Documents {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("folder") {
                    return .getKnowledgeBaseSummaryFolderResponseModel(try ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("url") { return .getKnowledgeBaseSummaryUrlResponseModel(try ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") {
                    return .getKnowledgeBaseSummaryFileResponseModel(try ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") {
                    return .getKnowledgeBaseSummaryTextResponseModel(try ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getKnowledgeBaseSummaryUrlResponseModel(let value): try ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel.coder.json(value)
                case .getKnowledgeBaseSummaryFileResponseModel(let value): try ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel.coder.json(value)
                case .getKnowledgeBaseSummaryTextResponseModel(let value): try ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel.coder.json(value)
                case .getKnowledgeBaseSummaryFolderResponseModel(let value): try ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetKnowledgeBaseListResponseModel {
    public enum Documents: Hashable, Sendable, JSON.Coded {
        indirect case getKnowledgeBaseSummaryUrlResponseModel(ElevenLabs.GetKnowledgeBaseSummaryURLResponseModel)
        indirect case getKnowledgeBaseSummaryFileResponseModel(ElevenLabs.GetKnowledgeBaseSummaryFileResponseModel)
        indirect case getKnowledgeBaseSummaryTextResponseModel(ElevenLabs.GetKnowledgeBaseSummaryTextResponseModel)
        indirect case getKnowledgeBaseSummaryFolderResponseModel(ElevenLabs.GetKnowledgeBaseSummaryFolderResponseModel)
        case other(JSON)
    }
}
