import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAgentRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteAgentRuleParams.SmbToolType.deleteAgentRule)
        public let smbToolType: ElevenLabs.DeleteAgentRuleParams.SmbToolType

        public init() {
            self.smbToolType = .deleteAgentRule
        }

        private init(smbToolType: ElevenLabs.DeleteAgentRuleParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteAgentRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteAgentRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteAgentRule = "delete_agent_rule"
    }
}
