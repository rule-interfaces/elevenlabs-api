import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerListLocationsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerListLocationsParams.SmbToolType.ownerListLocations)
        public let smbToolType: ElevenLabs.OwnerListLocationsParams.SmbToolType

        public init() {
            self.smbToolType = .ownerListLocations
        }

        private init(smbToolType: ElevenLabs.OwnerListLocationsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.OwnerListLocationsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerListLocationsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerListLocations = "owner_list_locations"
    }
}
