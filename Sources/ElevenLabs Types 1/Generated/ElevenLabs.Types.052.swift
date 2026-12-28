public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LargeResultHandling: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxTextResultLength: Int64?
        public var maxVoiceResultLength: Int64?

        public init(enabled: Bool, maxTextResultLength: Int64? = nil, maxVoiceResultLength: Int64? = nil) {
            self.enabled = enabled
            self.maxTextResultLength = maxTextResultLength
            self.maxVoiceResultLength = maxVoiceResultLength
        }
    }
}
