import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClientByPhoneParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetClientByPhoneParams.SmbToolType.getClientByPhone)
        public let smbToolType: ElevenLabs.GetClientByPhoneParams.SmbToolType

        public init() {
            self.smbToolType = .getClientByPhone
        }

        private init(smbToolType: ElevenLabs.GetClientByPhoneParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetClientByPhoneParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetClientByPhoneParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getClientByPhone = "get_client_by_phone"
    }
}
