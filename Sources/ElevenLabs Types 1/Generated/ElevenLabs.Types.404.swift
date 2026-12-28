public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseDocumentEntry: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.KnowledgeBaseDocumentEntry.TypeValue
        public var documentId: String
        public var content: String
        public var truncated: Bool?

        public init(documentId: String, content: String, truncated: Bool? = nil) {
            self.documentId = documentId
            self.content = content
            self.truncated = truncated
            self.type = .document
        }

        private init(type: ElevenLabs.KnowledgeBaseDocumentEntry.TypeValue, documentId: String, content: String, truncated: Bool?) {
            self.type = type
            self.documentId = documentId
            self.content = content
            self.truncated = truncated
        }
    }
}

extension ElevenLabs.KnowledgeBaseDocumentEntry.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.KnowledgeBaseDocumentEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case document
    }
}
