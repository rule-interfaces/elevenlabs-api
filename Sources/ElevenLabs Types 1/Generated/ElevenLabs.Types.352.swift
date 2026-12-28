import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelCalendarEventParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CancelCalendarEventParams.SmbToolType.cancelCalendarEvent)
        public let smbToolType: ElevenLabs.CancelCalendarEventParams.SmbToolType

        public init() {
            self.smbToolType = .cancelCalendarEvent
        }

        private init(smbToolType: ElevenLabs.CancelCalendarEventParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CancelCalendarEventParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CancelCalendarEventParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelCalendarEvent = "cancel_calendar_event"
    }
}
