public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAgentAvatarResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var avatarUrl: String?

        public init(agentId: String, avatarUrl: String? = nil) {
            self.agentId = agentId
            self.avatarUrl = avatarUrl
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentKnowledgebaseSizeResponseModel: Hashable, Sendable, JSON.Coded {
        public var numberOfPages: Double

        public init(numberOfPages: Double) {
            self.numberOfPages = numberOfPages
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentTestResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
