public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryErrorCommonModel: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var reason: String?

        public init(code: Int64, reason: String? = nil) {
            self.code = code
            self.reason = reason
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryRagUsageCommonModel: Hashable, Sendable, JSON.Coded {
        public var usageCount: Int64
        public var embeddingModel: String

        public init(usageCount: Int64, embeddingModel: String) {
            self.usageCount = usageCount
            self.embeddingModel = embeddingModel
        }
    }
}
