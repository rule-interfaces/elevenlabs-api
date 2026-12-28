public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseSourceFileUrlResponseModel: Hashable, Sendable, JSON.Coded {
        public var signedUrl: String

        public init(signedUrl: String) {
            self.signedUrl = signedUrl
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseDocumentChunkResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var content: String

        public init(id: String, name: String, content: String) {
            self.id = id
            self.name = name
            self.content = content
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisItemAttachmentDestination: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var branchId: String

        public init(agentId: String, branchId: String) {
            self.agentId = agentId
            self.branchId = branchId
        }
    }
}
