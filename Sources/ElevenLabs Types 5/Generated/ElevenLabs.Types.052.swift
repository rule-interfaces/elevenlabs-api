public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignConfigInput: Hashable, Sendable, JSON.Coded {
        public var policy: ElevenLabs.PolicyConfigInput?
        public var agentPolicies: [String: ElevenLabs.AgentPolicyOverrideInput]?
        public var whatsappVoicePolicy: ElevenLabs.AgentPolicyOverrideInput?

        public init(policy: ElevenLabs.PolicyConfigInput? = nil, agentPolicies: [String: ElevenLabs.AgentPolicyOverrideInput]? = nil, whatsappVoicePolicy: ElevenLabs.AgentPolicyOverrideInput? = nil) {
            self.policy = policy
            self.agentPolicies = agentPolicies
            self.whatsappVoicePolicy = whatsappVoicePolicy
        }
    }
}
