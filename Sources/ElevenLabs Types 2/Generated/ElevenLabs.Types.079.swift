public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspaceSoftDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String
        public var isDeleted: Bool

        public init(workspaceId: String, isDeleted: Bool) {
            self.workspaceId = workspaceId
            self.isDeleted = isDeleted
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspaceOnboardingResponse: Hashable, Sendable, JSON.Coded {
        public var customerFacingAgentId: String
        public var onboardingCompletedAtUnix: Int64?

        public init(customerFacingAgentId: String, onboardingCompletedAtUnix: Int64? = nil) {
            self.customerFacingAgentId = customerFacingAgentId
            self.onboardingCompletedAtUnix = onboardingCompletedAtUnix
        }
    }
}
