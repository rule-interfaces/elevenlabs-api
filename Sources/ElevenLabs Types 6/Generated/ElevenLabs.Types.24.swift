public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolsResponseModel: Hashable, Sendable, JSON.Coded {
        public var tools: [ElevenLabs.ToolResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(tools: [ElevenLabs.ToolResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.tools = tools
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
