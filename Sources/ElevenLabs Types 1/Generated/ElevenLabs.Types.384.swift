import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLocationParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateLocationParams.SmbToolType.createLocation)
        public let smbToolType: ElevenLabs.CreateLocationParams.SmbToolType

        public init() {
            self.smbToolType = .createLocation
        }

        private init(smbToolType: ElevenLabs.CreateLocationParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateLocationParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateLocationParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createLocation = "create_location"
    }
}
