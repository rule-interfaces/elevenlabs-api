import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetBookingSlugParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SetBookingSlugParams.SmbToolType.setBookingSlug)
        public let smbToolType: ElevenLabs.SetBookingSlugParams.SmbToolType

        public init() {
            self.smbToolType = .setBookingSlug
        }

        private init(smbToolType: ElevenLabs.SetBookingSlugParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.SetBookingSlugParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.SetBookingSlugParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setBookingSlug = "set_booking_slug"
    }
}
