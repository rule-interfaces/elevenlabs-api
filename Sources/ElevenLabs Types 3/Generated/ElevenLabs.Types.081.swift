public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationSettingsInput: Hashable, Sendable, JSON.Coded {
        public var criteria: [ElevenLabs.PromptEvaluationCriteria]?

        public init(criteria: [ElevenLabs.PromptEvaluationCriteria]? = nil) {
            self.criteria = criteria
        }
    }
}
