import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateServiceParams.SmbToolType.createService)
        public let smbToolType: ElevenLabs.CreateServiceParams.SmbToolType

        public init() {
            self.smbToolType = .createService
        }

        private init(smbToolType: ElevenLabs.CreateServiceParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateServiceParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateServiceParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createService = "create_service"
    }
}
