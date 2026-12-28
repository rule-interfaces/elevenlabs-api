import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionResellerWorkspaceResponse: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String
        public var businessName: String
        public var receptionistCount: Int64
        @Named("calls_last_30_days")
        public var callsLast30Days: Int64
        public var createdAtUnix: Int64
        public var metadata: [String: String]?
        public var billingTier: String?
        public var subscription: ElevenLabs.ResellerWorkspaceSubscription?
        public var chargeCustomer: Bool?
        public var canDelete: Bool?
        public var hasPaymentIssue: Bool?
        public var ownerEmail: String?
        public var onboardingCompletedAtUnix: Int64?
        public var memberResults: [ElevenLabs.TeamInviteResult]?

        public init(
            workspaceId: String,
            businessName: String,
            receptionistCount: Int64,
            callsLast30Days: Int64,
            createdAtUnix: Int64,
            metadata: [String: String]? = nil,
            billingTier: String? = nil,
            subscription: ElevenLabs.ResellerWorkspaceSubscription? = nil,
            chargeCustomer: Bool? = nil,
            canDelete: Bool? = nil,
            hasPaymentIssue: Bool? = nil,
            ownerEmail: String? = nil,
            onboardingCompletedAtUnix: Int64? = nil,
            memberResults: [ElevenLabs.TeamInviteResult]? = nil
        ) {
            self.workspaceId = workspaceId
            self.businessName = businessName
            self.receptionistCount = receptionistCount
            self.callsLast30Days = callsLast30Days
            self.createdAtUnix = createdAtUnix
            self.metadata = metadata
            self.billingTier = billingTier
            self.subscription = subscription
            self.chargeCustomer = chargeCustomer
            self.canDelete = canDelete
            self.hasPaymentIssue = hasPaymentIssue
            self.ownerEmail = ownerEmail
            self.onboardingCompletedAtUnix = onboardingCompletedAtUnix
            self.memberResults = memberResults
        }
    }
}
