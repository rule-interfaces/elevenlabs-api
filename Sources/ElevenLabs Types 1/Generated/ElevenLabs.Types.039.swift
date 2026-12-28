public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentConversationResponse: Hashable, Sendable, JSON.Coded {
        public var conversationId: String

        public init(conversationId: String) {
            self.conversationId = conversationId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindAgentsUserByIdentityResponseModel: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var identityId: String

        public init(userId: String, identityId: String) {
            self.userId = userId
            self.identityId = identityId
        }
    }
}
