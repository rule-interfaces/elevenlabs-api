import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateHolidayParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateHolidayParams.SmbToolType.createHoliday)
        public let smbToolType: ElevenLabs.CreateHolidayParams.SmbToolType

        public init() {
            self.smbToolType = .createHoliday
        }

        private init(smbToolType: ElevenLabs.CreateHolidayParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateHolidayParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateHolidayParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createHoliday = "create_holiday"
    }
}
