public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerUpcomingPayment: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String
        public var workspaceName: String
        public var subscription: ElevenLabs.ResellerWorkspaceSubscription
        public var planUsd: Double
        public var overageSoFarUsd: Double

        public init(workspaceId: String, workspaceName: String, subscription: ElevenLabs.ResellerWorkspaceSubscription, planUsd: Double, overageSoFarUsd: Double) {
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
            self.subscription = subscription
            self.planUsd = planUsd
            self.overageSoFarUsd = overageSoFarUsd
        }
    }
}
