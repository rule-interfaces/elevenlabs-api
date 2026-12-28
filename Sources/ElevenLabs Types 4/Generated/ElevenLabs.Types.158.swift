public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var softTimeoutConfig: ElevenLabs.SoftTimeoutConfigOverrideConfig?
        public var noisyEnvironmentMessage: Bool?

        public init(softTimeoutConfig: ElevenLabs.SoftTimeoutConfigOverrideConfig? = nil, noisyEnvironmentMessage: Bool? = nil) {
            self.softTimeoutConfig = softTimeoutConfig
            self.noisyEnvironmentMessage = noisyEnvironmentMessage
        }
    }
}
