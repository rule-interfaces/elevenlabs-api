public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThresholdGuardrail: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?
        public var threshold: Double?

        public init(isEnabled: Bool? = nil, threshold: Double? = nil) {
            self.isEnabled = isEnabled
            self.threshold = threshold
        }
    }
}
