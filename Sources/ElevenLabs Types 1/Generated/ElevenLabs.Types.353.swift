import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCalendarEventParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteCalendarEventParams.SmbToolType.deleteCalendarEvent)
        public let smbToolType: ElevenLabs.DeleteCalendarEventParams.SmbToolType

        public init() {
            self.smbToolType = .deleteCalendarEvent
        }

        private init(smbToolType: ElevenLabs.DeleteCalendarEventParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteCalendarEventParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteCalendarEventParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteCalendarEvent = "delete_calendar_event"
    }
}
