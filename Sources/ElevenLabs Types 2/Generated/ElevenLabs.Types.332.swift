import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLocationParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateLocationParams.SmbToolType.updateLocation)
        public let smbToolType: ElevenLabs.UpdateLocationParams.SmbToolType

        public init() {
            self.smbToolType = .updateLocation
        }

        private init(smbToolType: ElevenLabs.UpdateLocationParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateLocationParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateLocationParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateLocation = "update_location"
    }
}
