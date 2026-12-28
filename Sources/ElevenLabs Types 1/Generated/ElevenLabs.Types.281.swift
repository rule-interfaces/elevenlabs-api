public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var textOnly: Bool?
        public var maxDurationSeconds: Bool?

        public init(textOnly: Bool? = nil, maxDurationSeconds: Bool? = nil) {
            self.textOnly = textOnly
            self.maxDurationSeconds = maxDurationSeconds
        }
    }
}
