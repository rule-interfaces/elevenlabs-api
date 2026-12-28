public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextUsageClientEventData: Hashable, Sendable, JSON.Coded {
        public var eventId: Int64
        public var model: String
        public var contextTokens: Int64
        public var contextLimitTokens: Int64

        public init(eventId: Int64, model: String, contextTokens: Int64, contextLimitTokens: Int64) {
            self.eventId = eventId
            self.model = model
            self.contextTokens = contextTokens
            self.contextLimitTokens = contextLimitTokens
        }
    }
}
