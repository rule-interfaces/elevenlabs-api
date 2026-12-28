import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteServiceParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteServiceParams.SmbToolType.deleteService)
        public let smbToolType: ElevenLabs.DeleteServiceParams.SmbToolType

        public init() {
            self.smbToolType = .deleteService
        }

        private init(smbToolType: ElevenLabs.DeleteServiceParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteServiceParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteServiceParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteService = "delete_service"
    }
}
