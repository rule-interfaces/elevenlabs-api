import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateServiceParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateServiceParams.SmbToolType.updateService)
        public let smbToolType: ElevenLabs.UpdateServiceParams.SmbToolType

        public init() {
            self.smbToolType = .updateService
        }

        private init(smbToolType: ElevenLabs.UpdateServiceParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateServiceParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateServiceParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateService = "update_service"
    }
}
