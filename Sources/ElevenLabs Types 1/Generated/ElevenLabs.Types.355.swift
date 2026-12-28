import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentConfigParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetAgentConfigParams.SmbToolType.getAgentConfig)
        public let smbToolType: ElevenLabs.GetAgentConfigParams.SmbToolType

        public init() {
            self.smbToolType = .getAgentConfig
        }

        private init(smbToolType: ElevenLabs.GetAgentConfigParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetAgentConfigParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetAgentConfigParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getAgentConfig = "get_agent_config"
    }
}
