import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEndedEvent: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.StreamEndedEvent.TypeValue.streamEnded)
        public let type: ElevenLabs.StreamEndedEvent.TypeValue
        public var streamEndedEvent: ElevenLabs.StreamEndedData

        public init(streamEndedEvent: ElevenLabs.StreamEndedData) {
            self.streamEndedEvent = streamEndedEvent
            self.type = .streamEnded
        }

        private init(type: ElevenLabs.StreamEndedEvent.TypeValue, streamEndedEvent: ElevenLabs.StreamEndedData) {
            self.type = type
            self.streamEndedEvent = streamEndedEvent
        }
    }
}

extension ElevenLabs.StreamEndedEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.StreamEndedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case streamEnded = "stream_ended"
    }
}
