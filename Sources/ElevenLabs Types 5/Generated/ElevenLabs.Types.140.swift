public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGuardrailInput: Hashable, Sendable, JSON.Coded {
        public var config: ElevenLabs.CustomGuardrailsConfigInput?

        public init(config: ElevenLabs.CustomGuardrailsConfigInput? = nil) {
            self.config = config
        }
    }
}
