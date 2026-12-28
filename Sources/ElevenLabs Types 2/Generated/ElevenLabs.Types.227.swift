public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegionalProcessingSurchargeInfo: Hashable, Sendable, JSON.Coded {
        public var multiplier: Double

        public init(multiplier: Double) {
            self.multiplier = multiplier
        }
    }
}
