import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBookingPageAppearanceParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateBookingPageAppearanceParams.SmbToolType.updateBookingPageAppearance)
        public let smbToolType: ElevenLabs.UpdateBookingPageAppearanceParams.SmbToolType

        public init() {
            self.smbToolType = .updateBookingPageAppearance
        }

        private init(smbToolType: ElevenLabs.UpdateBookingPageAppearanceParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateBookingPageAppearanceParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateBookingPageAppearanceParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateBookingPageAppearance = "update_booking_page_appearance"
    }
}
