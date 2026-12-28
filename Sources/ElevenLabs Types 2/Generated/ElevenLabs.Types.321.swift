import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreCalendarEventParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.RestoreCalendarEventParams.SmbToolType.restoreCalendarEvent)
        public let smbToolType: ElevenLabs.RestoreCalendarEventParams.SmbToolType

        public init() {
            self.smbToolType = .restoreCalendarEvent
        }

        private init(smbToolType: ElevenLabs.RestoreCalendarEventParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.RestoreCalendarEventParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.RestoreCalendarEventParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restoreCalendarEvent = "restore_calendar_event"
    }
}
