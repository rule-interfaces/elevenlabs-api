public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCollectionPolicy: Hashable, Sendable, JSON.Coded {
        public var callbackTime: String?
        public var redirectPhoneNumber: String?
        public var stop: String?
        public var mappings: [String: String]?

        public init(callbackTime: String? = nil, redirectPhoneNumber: String? = nil, stop: String? = nil, mappings: [String: String]? = nil) {
            self.callbackTime = callbackTime
            self.redirectPhoneNumber = redirectPhoneNumber
            self.stop = stop
            self.mappings = mappings
        }
    }
}
