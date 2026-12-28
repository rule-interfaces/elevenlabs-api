import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOAuth2ClientCredsRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreateOAuth2ClientCredsRequest.AuthType.oauth2ClientCredentials)
        public let authType: ElevenLabs.CreateOAuth2ClientCredsRequest.AuthType
        public var provider: String
        public var clientId: String
        public var tokenUrl: String
        public var clientSecret: String
        public var scopes: [String]?
        public var extraParams: [String: String]?
        public var basicAuthInHeader: Bool?
        public var customHeaders: [String: String]?

        public init(
            name: String,
            provider: String,
            clientId: String,
            tokenUrl: String,
            clientSecret: String,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            basicAuthInHeader: Bool? = nil,
            customHeaders: [String: String]? = nil
        ) {
            self.name = name
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.customHeaders = customHeaders
            self.authType = .oauth2ClientCredentials
        }

        private init(
            name: String,
            authType: ElevenLabs.CreateOAuth2ClientCredsRequest.AuthType,
            provider: String,
            clientId: String,
            tokenUrl: String,
            clientSecret: String,
            scopes: [String]?,
            extraParams: [String: String]?,
            basicAuthInHeader: Bool?,
            customHeaders: [String: String]?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.customHeaders = customHeaders
        }
    }
}

extension ElevenLabs.CreateOAuth2ClientCredsRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateOAuth2ClientCredsRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2ClientCredentials = "oauth2_client_credentials"
    }
}
