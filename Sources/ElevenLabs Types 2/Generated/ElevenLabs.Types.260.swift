public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftTimeoutConfigOverride: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var additionalSoftTimeoutMessages: [String]?

        public init(message: String? = nil, additionalSoftTimeoutMessages: [String]? = nil) {
            self.message = message
            self.additionalSoftTimeoutMessages = additionalSoftTimeoutMessages
        }
    }
}
