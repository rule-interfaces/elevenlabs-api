public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseDocumentMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var createdAtUnixSecs: Int64
        public var lastUpdatedAtUnixSecs: Int64
        public var sizeBytes: Int64

        public init(createdAtUnixSecs: Int64, lastUpdatedAtUnixSecs: Int64, sizeBytes: Int64) {
            self.createdAtUnixSecs = createdAtUnixSecs
            self.lastUpdatedAtUnixSecs = lastUpdatedAtUnixSecs
            self.sizeBytes = sizeBytes
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseFolderPathSegmentResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String?

        public init(id: String, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
