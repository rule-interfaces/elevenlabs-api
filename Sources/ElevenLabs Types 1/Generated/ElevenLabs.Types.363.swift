import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAgentReferencesParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListAgentReferencesParams.SmbToolType.listAgentReferences)
        public let smbToolType: ElevenLabs.ListAgentReferencesParams.SmbToolType

        public init() {
            self.smbToolType = .listAgentReferences
        }

        private init(smbToolType: ElevenLabs.ListAgentReferencesParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListAgentReferencesParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListAgentReferencesParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listAgentReferences = "list_agent_references"
    }
}
