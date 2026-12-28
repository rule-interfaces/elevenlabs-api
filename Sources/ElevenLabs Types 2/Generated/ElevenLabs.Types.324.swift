import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAgentProcedureParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateAgentProcedureParams.SmbToolType.updateAgentProcedure)
        public let smbToolType: ElevenLabs.UpdateAgentProcedureParams.SmbToolType

        public init() {
            self.smbToolType = .updateAgentProcedure
        }

        private init(smbToolType: ElevenLabs.UpdateAgentProcedureParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateAgentProcedureParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateAgentProcedureParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateAgentProcedure = "update_agent_procedure"
    }
}
