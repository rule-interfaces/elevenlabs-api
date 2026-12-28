public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftTimeoutConfigOverrideConfig: Hashable, Sendable, JSON.Coded {
        public var message: Bool?
        public var additionalSoftTimeoutMessages: Bool?

        public init(message: Bool? = nil, additionalSoftTimeoutMessages: Bool? = nil) {
            self.message = message
            self.additionalSoftTimeoutMessages = additionalSoftTimeoutMessages
        }
    }
}
