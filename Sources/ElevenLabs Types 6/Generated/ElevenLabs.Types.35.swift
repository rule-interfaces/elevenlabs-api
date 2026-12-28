public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddLeadsResponse: Hashable, Sendable, JSON.Coded {
        public var campaign: ElevenLabs.CampaignResponse
        public var added: Int64

        public init(campaign: ElevenLabs.CampaignResponse, added: Int64) {
            self.campaign = campaign
            self.added = added
        }
    }
}
