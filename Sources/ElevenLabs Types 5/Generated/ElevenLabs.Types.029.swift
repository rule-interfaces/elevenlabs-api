public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentTopicsResponseModel: Hashable, Sendable, JSON.Coded {
        public var topics: [ElevenLabs.AgentTopicResponseModel]
        public var windowStartUnixSecs: Int64
        public var windowEndUnixSecs: Int64
        public var aggregatedRunCount: Int64?
        public var hasMore: Bool?
        public var nextCursor: String?

        public init(
            topics: [ElevenLabs.AgentTopicResponseModel],
            windowStartUnixSecs: Int64,
            windowEndUnixSecs: Int64,
            aggregatedRunCount: Int64? = nil,
            hasMore: Bool? = nil,
            nextCursor: String? = nil
        ) {
            self.topics = topics
            self.windowStartUnixSecs = windowStartUnixSecs
            self.windowEndUnixSecs = windowEndUnixSecs
            self.aggregatedRunCount = aggregatedRunCount
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
