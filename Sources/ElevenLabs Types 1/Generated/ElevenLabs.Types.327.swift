import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteClientParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteClientParams.SmbToolType.deleteClient)
        public let smbToolType: ElevenLabs.DeleteClientParams.SmbToolType

        public init() {
            self.smbToolType = .deleteClient
        }

        private init(smbToolType: ElevenLabs.DeleteClientParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteClientParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteClientParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteClient = "delete_client"
    }
}
