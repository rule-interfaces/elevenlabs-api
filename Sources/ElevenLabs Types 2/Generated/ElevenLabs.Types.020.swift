import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOAuth2ClientCredsRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateOAuth2ClientCredsRequest.AuthType.oauth2ClientCredentials)
        public let authType: ElevenLabs.UpdateOAuth2ClientCredsRequest.AuthType
        public var provider: String?
        public var clientId: String?
        public var scopes: [String]?
        public var extraParams: [String: String]?
        public var basicAuthInHeader: Bool?
        public var clientSecret: String?
        public var customHeaders: [String: String]?

        public init(
            provider: String? = nil,
            clientId: String? = nil,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            basicAuthInHeader: Bool? = nil,
            clientSecret: String? = nil,
            customHeaders: [String: String]? = nil
        ) {
            self.provider = provider
            self.clientId = clientId
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.clientSecret = clientSecret
            self.customHeaders = customHeaders
            self.authType = .oauth2ClientCredentials
        }

        private init(
            authType: ElevenLabs.UpdateOAuth2ClientCredsRequest.AuthType,
            provider: String?,
            clientId: String?,
            scopes: [String]?,
            extraParams: [String: String]?,
            basicAuthInHeader: Bool?,
            clientSecret: String?,
            customHeaders: [String: String]?
        ) {
            self.authType = authType
            self.provider = provider
            self.clientId = clientId
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.clientSecret = clientSecret
            self.customHeaders = customHeaders
        }
    }
}

extension ElevenLabs.UpdateOAuth2ClientCredsRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateOAuth2ClientCredsRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2ClientCredentials = "oauth2_client_credentials"
    }
}
