import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBearerAuthRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateBearerAuthRequest.AuthType.bearerAuth)
        public let authType: ElevenLabs.UpdateBearerAuthRequest.AuthType
        public var provider: String?
        public var token: String?

        public init(provider: String? = nil, token: String? = nil) {
            self.provider = provider
            self.token = token
            self.authType = .bearerAuth
        }

        private init(authType: ElevenLabs.UpdateBearerAuthRequest.AuthType, provider: String?, token: String?) {
            self.authType = authType
            self.provider = provider
            self.token = token
        }
    }
}

extension ElevenLabs.UpdateBearerAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateBearerAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerAuth = "bearer_auth"
    }
}
