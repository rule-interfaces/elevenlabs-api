public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPTrunkCredentialsRequestModel: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var password: String?

        public init(username: String, password: String? = nil) {
            self.username = username
            self.password = password
        }
    }
}
