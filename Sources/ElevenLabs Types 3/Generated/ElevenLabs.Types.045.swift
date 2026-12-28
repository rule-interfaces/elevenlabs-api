public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseDocumentChunksResponseModel: Hashable, Sendable, JSON.Coded {
        public var chunks: [ElevenLabs.KnowledgeBaseDocumentChunkResponseModel]
        public var nextCursor: String?

        public init(chunks: [ElevenLabs.KnowledgeBaseDocumentChunkResponseModel], nextCursor: String? = nil) {
            self.chunks = chunks
            self.nextCursor = nextCursor
        }
    }
}
