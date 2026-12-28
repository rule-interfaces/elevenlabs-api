import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCalendarEventsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListCalendarEventsParams.SmbToolType.listCalendarEvents)
        public let smbToolType: ElevenLabs.ListCalendarEventsParams.SmbToolType
        public var includeCancelled: Bool?

        public init(includeCancelled: Bool? = nil) {
            self.includeCancelled = includeCancelled
            self.smbToolType = .listCalendarEvents
        }

        private init(smbToolType: ElevenLabs.ListCalendarEventsParams.SmbToolType, includeCancelled: Bool?) {
            self.smbToolType = smbToolType
            self.includeCancelled = includeCancelled
        }
    }
}

extension ElevenLabs.ListCalendarEventsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListCalendarEventsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listCalendarEvents = "list_calendar_events"
    }
}
