import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseRagToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.KnowledgeBaseRagToolResultModel.ResultType.knowledgeBaseRagSuccess)
        public let resultType: ElevenLabs.KnowledgeBaseRagToolResultModel.ResultType
        public var status: ElevenLabs.KnowledgeBaseRagToolResultModel.Status?
        public var chunkCount: Int64?
        public var message: String?
        public var chunks: [ElevenLabs.KnowledgeBaseRagChunkModel]?

        public init(status: ElevenLabs.KnowledgeBaseRagToolResultModel.Status? = nil, chunkCount: Int64? = nil, message: String? = nil, chunks: [ElevenLabs.KnowledgeBaseRagChunkModel]? = nil) {
            self.status = status
            self.chunkCount = chunkCount
            self.message = message
            self.chunks = chunks
            self.resultType = .knowledgeBaseRagSuccess
        }

        private init(
            resultType: ElevenLabs.KnowledgeBaseRagToolResultModel.ResultType,
            status: ElevenLabs.KnowledgeBaseRagToolResultModel.Status?,
            chunkCount: Int64?,
            message: String?,
            chunks: [ElevenLabs.KnowledgeBaseRagChunkModel]?
        ) {
            self.resultType = resultType
            self.status = status
            self.chunkCount = chunkCount
            self.message = message
            self.chunks = chunks
        }
    }
}

extension ElevenLabs.KnowledgeBaseRagToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseRagToolResultModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "no_documents": .noDocuments
            case "no_results": .noResults
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .noDocuments: "no_documents"
        case .noResults: "no_results"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KnowledgeBaseRagToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case knowledgeBaseRagSuccess = "knowledge_base_rag_success"
    }
}

extension ElevenLabs.KnowledgeBaseRagToolResultModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case noDocuments
        case noResults
        case other(String)
    }
}
