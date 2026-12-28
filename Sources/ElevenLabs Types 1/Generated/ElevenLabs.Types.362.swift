import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentProceduresParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListAgentProceduresParams.SmbToolType.listAgentProcedures)
        public let smbToolType: ElevenLabs.ListAgentProceduresParams.SmbToolType

        public init() {
            self.smbToolType = .listAgentProcedures
        }

        private init(smbToolType: ElevenLabs.ListAgentProceduresParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListAgentProceduresParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListAgentProceduresParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listAgentProcedures = "list_agent_procedures"
    }
}
