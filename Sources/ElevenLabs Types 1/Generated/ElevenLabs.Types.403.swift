public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseRagChunkModel: Hashable, Sendable, JSON.Coded {
        public var chunkId: String
        public var documentId: String
        public var content: String

        public init(chunkId: String, documentId: String, content: String) {
            self.chunkId = chunkId
            self.documentId = documentId
            self.content = content
        }
    }
}
