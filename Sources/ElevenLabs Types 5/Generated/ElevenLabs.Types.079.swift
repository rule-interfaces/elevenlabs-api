public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionResellerWorkspaceBillingPeriods: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String
        public var businessName: String
        public var periods: [ElevenLabs.ReceptionResellerBillingPeriod]
        public var metadata: [String: String]?

        public init(workspaceId: String, businessName: String, periods: [ElevenLabs.ReceptionResellerBillingPeriod], metadata: [String: String]? = nil) {
            self.workspaceId = workspaceId
            self.businessName = businessName
            self.periods = periods
            self.metadata = metadata
        }
    }
}
