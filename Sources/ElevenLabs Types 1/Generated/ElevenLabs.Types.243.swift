public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseMetadataClientEventData: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON
        public var eventId: Int64

        public init(metadata: JSON, eventId: Int64) {
            self.metadata = metadata
            self.eventId = eventId
        }
    }
}
