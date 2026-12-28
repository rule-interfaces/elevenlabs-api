import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLocationsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListLocationsParams.SmbToolType.listLocations)
        public let smbToolType: ElevenLabs.ListLocationsParams.SmbToolType

        public init() {
            self.smbToolType = .listLocations
        }

        private init(smbToolType: ElevenLabs.ListLocationsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListLocationsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListLocationsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listLocations = "list_locations"
    }
}
