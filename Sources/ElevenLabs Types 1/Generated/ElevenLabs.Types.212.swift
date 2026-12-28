public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextualUpdateInfo: Hashable, Sendable, JSON.Coded {
        public var contextId: String
        public var isSuperseded: Bool?

        public init(contextId: String, isSuperseded: Bool? = nil) {
            self.contextId = contextId
            self.isSuperseded = isSuperseded
        }
    }
}
