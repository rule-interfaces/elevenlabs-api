import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolCallEvent: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ClientToolCallEvent.TypeValue.clientToolCall)
        public let type: ElevenLabs.ClientToolCallEvent.TypeValue
        public var clientToolCall: ElevenLabs.ClientToolCallClientEventData

        public init(clientToolCall: ElevenLabs.ClientToolCallClientEventData) {
            self.clientToolCall = clientToolCall
            self.type = .clientToolCall
        }

        private init(type: ElevenLabs.ClientToolCallEvent.TypeValue, clientToolCall: ElevenLabs.ClientToolCallClientEventData) {
            self.type = type
            self.clientToolCall = clientToolCall
        }
    }
}

extension ElevenLabs.ClientToolCallEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ClientToolCallEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientToolCall = "client_tool_call"
    }
}
