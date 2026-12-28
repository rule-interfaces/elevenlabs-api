import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBookingSlugStatusParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetBookingSlugStatusParams.SmbToolType.getBookingSlugStatus)
        public let smbToolType: ElevenLabs.GetBookingSlugStatusParams.SmbToolType

        public init() {
            self.smbToolType = .getBookingSlugStatus
        }

        private init(smbToolType: ElevenLabs.GetBookingSlugStatusParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetBookingSlugStatusParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetBookingSlugStatusParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getBookingSlugStatus = "get_booking_slug_status"
    }
}
