import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAgentRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateAgentRuleParams.SmbToolType.updateAgentRule)
        public let smbToolType: ElevenLabs.UpdateAgentRuleParams.SmbToolType

        public init() {
            self.smbToolType = .updateAgentRule
        }

        private init(smbToolType: ElevenLabs.UpdateAgentRuleParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateAgentRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateAgentRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateAgentRule = "update_agent_rule"
    }
}
