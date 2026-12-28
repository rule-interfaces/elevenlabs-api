public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseChunkEntry: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.KnowledgeBaseChunkEntry.TypeValue
        public var documentId: String
        public var content: String
        public var sourceUrl: String?

        public init(documentId: String, content: String, sourceUrl: String? = nil) {
            self.documentId = documentId
            self.content = content
            self.sourceUrl = sourceUrl
            self.type = .chunk
        }

        private init(type: ElevenLabs.KnowledgeBaseChunkEntry.TypeValue, documentId: String, content: String, sourceUrl: String?) {
            self.type = type
            self.documentId = documentId
            self.content = content
            self.sourceUrl = sourceUrl
        }
    }
}

extension ElevenLabs.KnowledgeBaseChunkEntry.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseChunkEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chunk
    }
}
