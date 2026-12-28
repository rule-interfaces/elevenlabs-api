import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentRulesParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListAgentRulesParams.SmbToolType.listAgentRules)
        public let smbToolType: ElevenLabs.ListAgentRulesParams.SmbToolType

        public init() {
            self.smbToolType = .listAgentRules
        }

        private init(smbToolType: ElevenLabs.ListAgentRulesParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListAgentRulesParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListAgentRulesParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listAgentRules = "list_agent_rules"
    }
}
