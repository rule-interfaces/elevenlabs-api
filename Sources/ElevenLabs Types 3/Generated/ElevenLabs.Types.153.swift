public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationConfig: Hashable, Sendable, JSON.Coded {
        public var sexual: ElevenLabs.ThresholdGuardrail?
        public var violence: ElevenLabs.ThresholdGuardrail?
        public var violenceGraphic: ElevenLabs.ThresholdGuardrail?
        public var harassment: ElevenLabs.ThresholdGuardrail?
        public var harassmentThreatening: ElevenLabs.ThresholdGuardrail?
        public var hate: ElevenLabs.ThresholdGuardrail?
        public var hateThreatening: ElevenLabs.ThresholdGuardrail?
        public var selfHarmInstructions: ElevenLabs.ThresholdGuardrail?
        public var selfHarm: ElevenLabs.ThresholdGuardrail?
        public var selfHarmIntent: ElevenLabs.ThresholdGuardrail?
        public var sexualMinors: ElevenLabs.ThresholdGuardrail?

        public init(
            sexual: ElevenLabs.ThresholdGuardrail? = nil,
            violence: ElevenLabs.ThresholdGuardrail? = nil,
            violenceGraphic: ElevenLabs.ThresholdGuardrail? = nil,
            harassment: ElevenLabs.ThresholdGuardrail? = nil,
            harassmentThreatening: ElevenLabs.ThresholdGuardrail? = nil,
            hate: ElevenLabs.ThresholdGuardrail? = nil,
            hateThreatening: ElevenLabs.ThresholdGuardrail? = nil,
            selfHarmInstructions: ElevenLabs.ThresholdGuardrail? = nil,
            selfHarm: ElevenLabs.ThresholdGuardrail? = nil,
            selfHarmIntent: ElevenLabs.ThresholdGuardrail? = nil,
            sexualMinors: ElevenLabs.ThresholdGuardrail? = nil
        ) {
            self.sexual = sexual
            self.violence = violence
            self.violenceGraphic = violenceGraphic
            self.harassment = harassment
            self.harassmentThreatening = harassmentThreatening
            self.hate = hate
            self.hateThreatening = hateThreatening
            self.selfHarmInstructions = selfHarmInstructions
            self.selfHarm = selfHarm
            self.selfHarmIntent = selfHarmIntent
            self.sexualMinors = sexualMinors
        }
    }
}
