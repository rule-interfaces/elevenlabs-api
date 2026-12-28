public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceBatchCallsResponse: Hashable, Sendable, JSON.Coded {
        public var batchCalls: [ElevenLabs.BatchCallResponse]
        public var nextDoc: String?
        public var hasMore: Bool?

        public init(batchCalls: [ElevenLabs.BatchCallResponse], nextDoc: String? = nil, hasMore: Bool? = nil) {
            self.batchCalls = batchCalls
            self.nextDoc = nextDoc
            self.hasMore = hasMore
        }
    }
}
