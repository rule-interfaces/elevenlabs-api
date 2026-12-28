import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateClientParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateClientParams.SmbToolType.updateClient)
        public let smbToolType: ElevenLabs.UpdateClientParams.SmbToolType

        public init() {
            self.smbToolType = .updateClient
        }

        private init(smbToolType: ElevenLabs.UpdateClientParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateClientParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateClientParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateClient = "update_client"
    }
}
