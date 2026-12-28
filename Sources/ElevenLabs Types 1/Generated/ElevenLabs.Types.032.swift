public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAgentHoldAudioResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String

        public init(agentId: String) {
            self.agentId = agentId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignableUserResponseModel: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var email: String
        public var isServiceAccount: Bool
        public var hasAccess: Bool
        public var firstName: String?

        public init(userId: String, email: String, isServiceAccount: Bool, hasAccess: Bool, firstName: String? = nil) {
            self.userId = userId
            self.email = email
            self.isServiceAccount = isServiceAccount
            self.hasAccess = hasAccess
            self.firstName = firstName
        }
    }
}
