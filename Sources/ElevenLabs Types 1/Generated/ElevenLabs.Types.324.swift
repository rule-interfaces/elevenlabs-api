import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListClientsParams.SmbToolType.listClients)
        public let smbToolType: ElevenLabs.ListClientsParams.SmbToolType

        public init() {
            self.smbToolType = .listClients
        }

        private init(smbToolType: ElevenLabs.ListClientsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListClientsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListClientsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listClients = "list_clients"
    }
}
