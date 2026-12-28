import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClientParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateClientParams.SmbToolType.createClient)
        public let smbToolType: ElevenLabs.CreateClientParams.SmbToolType

        public init() {
            self.smbToolType = .createClient
        }

        private init(smbToolType: ElevenLabs.CreateClientParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateClientParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateClientParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createClient = "create_client"
    }
}
