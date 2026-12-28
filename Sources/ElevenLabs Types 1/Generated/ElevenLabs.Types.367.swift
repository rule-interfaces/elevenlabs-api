import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListHolidaysParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListHolidaysParams.SmbToolType.listHolidays)
        public let smbToolType: ElevenLabs.ListHolidaysParams.SmbToolType

        public init() {
            self.smbToolType = .listHolidays
        }

        private init(smbToolType: ElevenLabs.ListHolidaysParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListHolidaysParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListHolidaysParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listHolidays = "list_holidays"
    }
}
