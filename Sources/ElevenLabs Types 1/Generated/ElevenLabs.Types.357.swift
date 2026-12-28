import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateAgentRuleParams.SmbToolType.createAgentRule)
        public let smbToolType: ElevenLabs.CreateAgentRuleParams.SmbToolType

        public init() {
            self.smbToolType = .createAgentRule
        }

        private init(smbToolType: ElevenLabs.CreateAgentRuleParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateAgentRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateAgentRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createAgentRule = "create_agent_rule"
    }
}
