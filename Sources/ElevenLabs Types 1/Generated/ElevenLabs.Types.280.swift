public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASRConversationalConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var keywords: Bool?

        public init(keywords: Bool? = nil) {
            self.keywords = keywords
        }
    }
}
