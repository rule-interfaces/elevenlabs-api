import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBookingPageSettingsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateBookingPageSettingsParams.SmbToolType.updateBookingPageSettings)
        public let smbToolType: ElevenLabs.UpdateBookingPageSettingsParams.SmbToolType

        public init() {
            self.smbToolType = .updateBookingPageSettings
        }

        private init(smbToolType: ElevenLabs.UpdateBookingPageSettingsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateBookingPageSettingsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateBookingPageSettingsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateBookingPageSettings = "update_booking_page_settings"
    }
}
