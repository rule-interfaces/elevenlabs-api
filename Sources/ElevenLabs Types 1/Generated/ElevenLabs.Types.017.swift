import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBasicAuthRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreateBasicAuthRequest.AuthType.basicAuth)
        public let authType: ElevenLabs.CreateBasicAuthRequest.AuthType
        public var provider: String
        public var username: String
        public var password: String

        public init(name: String, provider: String, username: String, password: String) {
            self.name = name
            self.provider = provider
            self.username = username
            self.password = password
            self.authType = .basicAuth
        }

        private init(name: String, authType: ElevenLabs.CreateBasicAuthRequest.AuthType, provider: String, username: String, password: String) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.username = username
            self.password = password
        }
    }
}

extension ElevenLabs.CreateBasicAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateBasicAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basicAuth = "basic_auth"
    }
}
