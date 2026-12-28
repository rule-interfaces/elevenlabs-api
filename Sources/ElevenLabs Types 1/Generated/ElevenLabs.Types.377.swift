import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBookingPageSettingsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetBookingPageSettingsParams.SmbToolType.getBookingPageSettings)
        public let smbToolType: ElevenLabs.GetBookingPageSettingsParams.SmbToolType

        public init() {
            self.smbToolType = .getBookingPageSettings
        }

        private init(smbToolType: ElevenLabs.GetBookingPageSettingsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetBookingPageSettingsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetBookingPageSettingsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getBookingPageSettings = "get_booking_page_settings"
    }
}
