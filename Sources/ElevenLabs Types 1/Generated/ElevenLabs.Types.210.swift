public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationReasoningModel: Hashable, Sendable, JSON.Coded {
        public var summary: String?
        public var providerRedact: Bool?

        public init(summary: String? = nil, providerRedact: Bool? = nil) {
            self.summary = summary
            self.providerRedact = providerRedact
        }
    }
}
