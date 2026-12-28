import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLocationParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteLocationParams.SmbToolType.deleteLocation)
        public let smbToolType: ElevenLabs.DeleteLocationParams.SmbToolType

        public init() {
            self.smbToolType = .deleteLocation
        }

        private init(smbToolType: ElevenLabs.DeleteLocationParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteLocationParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteLocationParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteLocation = "delete_location"
    }
}
