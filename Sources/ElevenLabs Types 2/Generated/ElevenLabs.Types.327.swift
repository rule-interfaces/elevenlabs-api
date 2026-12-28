import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBusinessInfoParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateBusinessInfoParams.SmbToolType.updateBusinessInfo)
        public let smbToolType: ElevenLabs.UpdateBusinessInfoParams.SmbToolType

        public init() {
            self.smbToolType = .updateBusinessInfo
        }

        private init(smbToolType: ElevenLabs.UpdateBusinessInfoParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateBusinessInfoParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateBusinessInfoParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateBusinessInfo = "update_business_info"
    }
}
