public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentConfig: Hashable, Sendable, JSON.Coded {
        public var sexual: ElevenLabs.ContentThresholdGuardrail?
        public var violence: ElevenLabs.ContentThresholdGuardrail?
        public var harassment: ElevenLabs.ContentThresholdGuardrail?
        public var selfHarm: ElevenLabs.ContentThresholdGuardrail?
        public var profanity: ElevenLabs.ContentThresholdGuardrail?
        public var religionOrPolitics: ElevenLabs.ContentThresholdGuardrail?
        public var medicalAndLegalInformation: ElevenLabs.ContentThresholdGuardrail?

        public init(
            sexual: ElevenLabs.ContentThresholdGuardrail? = nil,
            violence: ElevenLabs.ContentThresholdGuardrail? = nil,
            harassment: ElevenLabs.ContentThresholdGuardrail? = nil,
            selfHarm: ElevenLabs.ContentThresholdGuardrail? = nil,
            profanity: ElevenLabs.ContentThresholdGuardrail? = nil,
            religionOrPolitics: ElevenLabs.ContentThresholdGuardrail? = nil,
            medicalAndLegalInformation: ElevenLabs.ContentThresholdGuardrail? = nil
        ) {
            self.sexual = sexual
            self.violence = violence
            self.harassment = harassment
            self.selfHarm = selfHarm
            self.profanity = profanity
            self.religionOrPolitics = religionOrPolitics
            self.medicalAndLegalInformation = medicalAndLegalInformation
        }
    }
}
