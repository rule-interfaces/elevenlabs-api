public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnConfigOverride: Hashable, Sendable, JSON.Coded {
        public var softTimeoutConfig: ElevenLabs.SoftTimeoutConfigOverride?
        public var noisyEnvironmentMessage: String?

        public init(softTimeoutConfig: ElevenLabs.SoftTimeoutConfigOverride? = nil, noisyEnvironmentMessage: String? = nil) {
            self.softTimeoutConfig = softTimeoutConfig
            self.noisyEnvironmentMessage = noisyEnvironmentMessage
        }
    }
}
