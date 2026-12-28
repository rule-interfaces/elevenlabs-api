import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCalendarEventParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateCalendarEventParams.SmbToolType.updateCalendarEvent)
        public let smbToolType: ElevenLabs.UpdateCalendarEventParams.SmbToolType

        public init() {
            self.smbToolType = .updateCalendarEvent
        }

        private init(smbToolType: ElevenLabs.UpdateCalendarEventParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.UpdateCalendarEventParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateCalendarEventParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateCalendarEvent = "update_calendar_event"
    }
}
