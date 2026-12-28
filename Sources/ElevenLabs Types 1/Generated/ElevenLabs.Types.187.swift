public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASRConversationalConfigOverride: Hashable, Sendable, JSON.Coded {
        public var keywords: [String]?

        public init(keywords: [String]? = nil) {
            self.keywords = keywords
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationConfigOverride: Hashable, Sendable, JSON.Coded {
        public var textOnly: Bool?
        public var maxDurationSeconds: Int64?

        public init(textOnly: Bool? = nil, maxDurationSeconds: Int64? = nil) {
            self.textOnly = textOnly
            self.maxDurationSeconds = maxDurationSeconds
        }
    }
}
