import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBearerAuthRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreateBearerAuthRequest.AuthType.bearerAuth)
        public let authType: ElevenLabs.CreateBearerAuthRequest.AuthType
        public var provider: String
        public var token: String

        public init(name: String, provider: String, token: String) {
            self.name = name
            self.provider = provider
            self.token = token
            self.authType = .bearerAuth
        }

        private init(name: String, authType: ElevenLabs.CreateBearerAuthRequest.AuthType, provider: String, token: String) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.token = token
        }
    }
}

extension ElevenLabs.CreateBearerAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateBearerAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerAuth = "bearer_auth"
    }
}
