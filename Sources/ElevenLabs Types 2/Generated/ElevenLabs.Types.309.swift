import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchClientsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SearchClientsParams.SmbToolType.searchClients)
        public let smbToolType: ElevenLabs.SearchClientsParams.SmbToolType

        public init() {
            self.smbToolType = .searchClients
        }

        private init(smbToolType: ElevenLabs.SearchClientsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.SearchClientsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.SearchClientsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchClients = "search_clients"
    }
}
