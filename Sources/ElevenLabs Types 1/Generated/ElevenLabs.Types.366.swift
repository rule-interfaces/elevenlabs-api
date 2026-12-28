import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAgentProcedureParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteAgentProcedureParams.SmbToolType.deleteAgentProcedure)
        public let smbToolType: ElevenLabs.DeleteAgentProcedureParams.SmbToolType

        public init() {
            self.smbToolType = .deleteAgentProcedure
        }

        private init(smbToolType: ElevenLabs.DeleteAgentProcedureParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteAgentProcedureParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteAgentProcedureParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteAgentProcedure = "delete_agent_procedure"
    }
}
