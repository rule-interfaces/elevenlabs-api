import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentProcedureParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateAgentProcedureParams.SmbToolType.createAgentProcedure)
        public let smbToolType: ElevenLabs.CreateAgentProcedureParams.SmbToolType

        public init() {
            self.smbToolType = .createAgentProcedure
        }

        private init(smbToolType: ElevenLabs.CreateAgentProcedureParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateAgentProcedureParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateAgentProcedureParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createAgentProcedure = "create_agent_procedure"
    }
}
