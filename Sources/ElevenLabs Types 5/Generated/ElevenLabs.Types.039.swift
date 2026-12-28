public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGDocumentIndexesResponseModel: Hashable, Sendable, JSON.Coded {
        public var indexes: [ElevenLabs.RAGDocumentIndexResponseModel]

        public init(indexes: [ElevenLabs.RAGDocumentIndexResponseModel]) {
            self.indexes = indexes
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseContentSearchResponseModel: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.KnowledgeBaseContentSearchResult]
        public var nextCursor: String?

        public init(results: [ElevenLabs.KnowledgeBaseContentSearchResult], nextCursor: String? = nil) {
            self.results = results
            self.nextCursor = nextCursor
        }
    }
}
