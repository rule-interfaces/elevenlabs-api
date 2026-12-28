import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHolidayParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteHolidayParams.SmbToolType.deleteHoliday)
        public let smbToolType: ElevenLabs.DeleteHolidayParams.SmbToolType

        public init() {
            self.smbToolType = .deleteHoliday
        }

        private init(smbToolType: ElevenLabs.DeleteHolidayParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteHolidayParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteHolidayParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteHoliday = "delete_holiday"
    }
}
