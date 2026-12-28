public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGuardrailsConfigOutput: Hashable, Sendable, JSON.Coded {
        public var configs: [ElevenLabs.CustomGuardrailConfig]?

        public init(configs: [ElevenLabs.CustomGuardrailConfig]? = nil) {
            self.configs = configs
        }
    }
}
