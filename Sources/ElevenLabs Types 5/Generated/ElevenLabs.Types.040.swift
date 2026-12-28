public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetToolExecutionsPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var executions: [ElevenLabs.ToolExecutionResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(executions: [ElevenLabs.ToolExecutionResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.executions = executions
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
