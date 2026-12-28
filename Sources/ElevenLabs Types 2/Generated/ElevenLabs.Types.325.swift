import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateHolidayParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateHolidayParams.SmbToolType.updateHoliday)
        public let smbToolType: ElevenLabs.UpdateHolidayParams.SmbToolType

        public init() {
            self.smbToolType = .updateHoliday
        }

        private init(smbToolType: ElevenLabs.UpdateHolidayParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateHolidayParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateHolidayParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateHoliday = "update_holiday"
    }
}
