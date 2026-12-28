public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignConfigOutput: Hashable, Sendable, JSON.Coded {
        public var policy: ElevenLabs.PolicyConfigOutput?
        public var agentPolicies: [String: ElevenLabs.AgentPolicyOverrideOutput]?
        public var whatsappVoicePolicy: ElevenLabs.AgentPolicyOverrideOutput?

        public init(
            policy: ElevenLabs.PolicyConfigOutput? = nil,
            agentPolicies: [String: ElevenLabs.AgentPolicyOverrideOutput]? = nil,
            whatsappVoicePolicy: ElevenLabs.AgentPolicyOverrideOutput? = nil
        ) {
            self.policy = policy
            self.agentPolicies = agentPolicies
            self.whatsappVoicePolicy = whatsappVoicePolicy
        }
    }
}
