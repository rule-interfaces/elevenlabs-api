import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAgentConfigParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateAgentConfigParams.SmbToolType.updateAgentConfig)
        public let smbToolType: ElevenLabs.UpdateAgentConfigParams.SmbToolType

        public init() {
            self.smbToolType = .updateAgentConfig
        }

        private init(smbToolType: ElevenLabs.UpdateAgentConfigParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateAgentConfigParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateAgentConfigParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateAgentConfig = "update_agent_config"
    }
}
