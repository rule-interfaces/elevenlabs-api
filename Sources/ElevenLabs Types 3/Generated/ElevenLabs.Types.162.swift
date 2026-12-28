import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseToolResultModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.KnowledgeBaseToolResultModel.ResultType.knowledgeBaseSuccess)
        public let resultType: ElevenLabs.KnowledgeBaseToolResultModel.ResultType
        public var status: ElevenLabs.KnowledgeBaseToolResultModel.Status?
        public var chunkCount: Int64?
        public var message: String?
        public var entries: [ElevenLabs.KnowledgeBaseToolResultModel.Entries]?

        public init(
            status: ElevenLabs.KnowledgeBaseToolResultModel.Status? = nil,
            chunkCount: Int64? = nil,
            message: String? = nil,
            entries: [ElevenLabs.KnowledgeBaseToolResultModel.Entries]? = nil
        ) {
            self.status = status
            self.chunkCount = chunkCount
            self.message = message
            self.entries = entries
            self.resultType = .knowledgeBaseSuccess
        }

        private init(
            resultType: ElevenLabs.KnowledgeBaseToolResultModel.ResultType,
            status: ElevenLabs.KnowledgeBaseToolResultModel.Status?,
            chunkCount: Int64?,
            message: String?,
            entries: [ElevenLabs.KnowledgeBaseToolResultModel.Entries]?
        ) {
            self.resultType = resultType
            self.status = status
            self.chunkCount = chunkCount
            self.message = message
            self.entries = entries
        }
    }
}

extension ElevenLabs.KnowledgeBaseToolResultModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseToolResultModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "no_matching_documents": .noMatchingDocuments
            case "no_results": .noResults
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .noMatchingDocuments: "no_matching_documents"
        case .noResults: "no_results"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KnowledgeBaseToolResultModel.Entries {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("document") { return .knowledgeBaseDocumentEntry(try ElevenLabs.KnowledgeBaseDocumentEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("chunk") { return .knowledgeBaseChunkEntry(try ElevenLabs.KnowledgeBaseChunkEntry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .knowledgeBaseDocumentEntry(let value): try ElevenLabs.KnowledgeBaseDocumentEntry.coder.json(value)
                case .knowledgeBaseChunkEntry(let value): try ElevenLabs.KnowledgeBaseChunkEntry.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.KnowledgeBaseToolResultModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case knowledgeBaseSuccess = "knowledge_base_success"
    }
}

extension ElevenLabs.KnowledgeBaseToolResultModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case noMatchingDocuments
        case noResults
        case other(String)
    }
}

extension ElevenLabs.KnowledgeBaseToolResultModel {
    public enum Entries: Hashable, Sendable, JSON.Coded {
        indirect case knowledgeBaseDocumentEntry(ElevenLabs.KnowledgeBaseDocumentEntry)
        indirect case knowledgeBaseChunkEntry(ElevenLabs.KnowledgeBaseChunkEntry)
        case other(JSON)
    }
}
