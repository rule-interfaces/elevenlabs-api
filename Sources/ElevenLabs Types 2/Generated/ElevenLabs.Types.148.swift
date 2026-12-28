public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignSummaryCounts: Hashable, Sendable, JSON.Coded {
        public var leads: Int64
        public var terminalLeads: Int64
        public var openAttention: Int64
        public var delivery: ElevenLabs.RecipientDeliveryCounts?

        public init(leads: Int64, terminalLeads: Int64, openAttention: Int64, delivery: ElevenLabs.RecipientDeliveryCounts? = nil) {
            self.leads = leads
            self.terminalLeads = terminalLeads
            self.openAttention = openAttention
            self.delivery = delivery
        }
    }
}
