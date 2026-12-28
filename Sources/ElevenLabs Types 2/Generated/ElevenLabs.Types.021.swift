import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBasicAuthRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateBasicAuthRequest.AuthType.basicAuth)
        public let authType: ElevenLabs.UpdateBasicAuthRequest.AuthType
        public var provider: String?
        public var username: String?
        public var password: String?

        public init(provider: String? = nil, username: String? = nil, password: String? = nil) {
            self.provider = provider
            self.username = username
            self.password = password
            self.authType = .basicAuth
        }

        private init(authType: ElevenLabs.UpdateBasicAuthRequest.AuthType, provider: String?, username: String?, password: String?) {
            self.authType = authType
            self.provider = provider
            self.username = username
            self.password = password
        }
    }
}

extension ElevenLabs.UpdateBasicAuthRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateBasicAuthRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basicAuth = "basic_auth"
    }
}
