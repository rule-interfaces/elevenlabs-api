public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureStatusCommonModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var used: Bool?

        public init(enabled: Bool? = nil, used: Bool? = nil) {
            self.enabled = enabled
            self.used = used
        }
    }
}
