public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingHours: Hashable, Sendable, JSON.Coded {
        public var hours: [String: [ElevenLabs.TimeRangeModel]]?
        public var timezone: String?

        public init(hours: [String: [ElevenLabs.TimeRangeModel]]? = nil, timezone: String? = nil) {
            self.hours = hours
            self.timezone = timezone
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationsResponse: Hashable, Sendable, JSON.Coded {
        public var bulkOperations: [ElevenLabs.BulkOperationSummary]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(bulkOperations: [ElevenLabs.BulkOperationSummary], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.bulkOperations = bulkOperations
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
