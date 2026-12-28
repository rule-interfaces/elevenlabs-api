public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionPronunciationRulesResponse: Hashable, Sendable, JSON.Coded {
        public var rules: [ElevenLabs.ReceptionPronunciationRule]?

        public init(rules: [ElevenLabs.ReceptionPronunciationRule]? = nil) {
            self.rules = rules
        }
    }
}
