import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextUsageClientEvent: Hashable, Sendable, JSON.Coded {
        public var contextUsageEvent: ElevenLabs.ContextUsageClientEventData
        @Absent(ElevenLabs.ContextUsageClientEvent.TypeValue.contextUsage)
        public let type: ElevenLabs.ContextUsageClientEvent.TypeValue

        public init(contextUsageEvent: ElevenLabs.ContextUsageClientEventData) {
            self.contextUsageEvent = contextUsageEvent
            self.type = .contextUsage
        }

        private init(contextUsageEvent: ElevenLabs.ContextUsageClientEventData, type: ElevenLabs.ContextUsageClientEvent.TypeValue) {
            self.contextUsageEvent = contextUsageEvent
            self.type = type
        }
    }
}

extension ElevenLabs.ContextUsageClientEvent.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ContextUsageClientEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contextUsage = "context_usage"
    }
}
