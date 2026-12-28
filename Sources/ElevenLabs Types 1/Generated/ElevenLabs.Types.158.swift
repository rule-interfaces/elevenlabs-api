public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DTMFInputConfig: Hashable, Sendable, JSON.Coded {
        public var dtmfInputTimeout: Double?
        public var hashTerminator: Bool?
        public var redactInput: Bool?

        public init(dtmfInputTimeout: Double? = nil, hashTerminator: Bool? = nil, redactInput: Bool? = nil) {
            self.dtmfInputTimeout = dtmfInputTimeout
            self.hashTerminator = hashTerminator
            self.redactInput = redactInput
        }
    }
}
