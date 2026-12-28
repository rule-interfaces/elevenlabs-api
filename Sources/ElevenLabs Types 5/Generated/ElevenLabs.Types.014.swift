public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAuthConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var authConnections: [ElevenLabs.ListAuthConnectionsResponse.AuthConnections]

        public init(authConnections: [ElevenLabs.ListAuthConnectionsResponse.AuthConnections]) {
            self.authConnections = authConnections
        }
    }
}

extension ElevenLabs.ListAuthConnectionsResponse.AuthConnections {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("whatsapp_auth") && json["provider"] == .string("whatsapp") {
                    return .whatsAppAuthResponse(try ElevenLabs.WhatsAppAuthResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("slack_bot_auth") && json["provider"] == .string("Slack") {
                    return .slackBotAuthResponse(try ElevenLabs.SlackBotAuthResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("api_integration_oauth2_custom_app") {
                    return .apiIntegrationOAuth2CustomAppResponse(try ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("oauth2_jwt") { return .oAuth2JwtResponse(try ElevenLabs.OAuth2JWTResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("api_integration_oauth2_auth_code") {
                    return .apiIntegrationOAuth2AuthCodeResponse(try ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("oauth2_password_grant") { return .oAuth2PasswordGrantResponse(try ElevenLabs.OAuth2PasswordGrantResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("private_key_jwt") { return .privateKeyJwtResponse(try ElevenLabs.PrivateKeyJWTResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("oauth2_client_credentials") { return .oAuth2ClientCredsResponse(try ElevenLabs.OAuth2ClientCredsResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("refresh_token_auth") { return .refreshTokenAuthResponse(try ElevenLabs.RefreshTokenAuthResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("basic_auth") { return .basicAuthResponse(try ElevenLabs.BasicAuthResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("custom_header_auth") { return .customHeaderAuthResponse(try ElevenLabs.CustomHeaderAuthResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("bearer_auth") { return .bearerAuthResponse(try ElevenLabs.BearerAuthResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("mtls") { return .mtlsAuthResponse(try ElevenLabs.MTLSAuthResponse.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("url_secret") { return .urlSecretAuthResponse(try ElevenLabs.UrlSecretAuthResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oAuth2ClientCredsResponse(let value): try ElevenLabs.OAuth2ClientCredsResponse.coder.json(value)
                case .refreshTokenAuthResponse(let value): try ElevenLabs.RefreshTokenAuthResponse.coder.json(value)
                case .oAuth2PasswordGrantResponse(let value): try ElevenLabs.OAuth2PasswordGrantResponse.coder.json(value)
                case .basicAuthResponse(let value): try ElevenLabs.BasicAuthResponse.coder.json(value)
                case .bearerAuthResponse(let value): try ElevenLabs.BearerAuthResponse.coder.json(value)
                case .oAuth2JwtResponse(let value): try ElevenLabs.OAuth2JWTResponse.coder.json(value)
                case .privateKeyJwtResponse(let value): try ElevenLabs.PrivateKeyJWTResponse.coder.json(value)
                case .mtlsAuthResponse(let value): try ElevenLabs.MTLSAuthResponse.coder.json(value)
                case .customHeaderAuthResponse(let value): try ElevenLabs.CustomHeaderAuthResponse.coder.json(value)
                case .apiIntegrationOAuth2AuthCodeResponse(let value): try ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.coder.json(value)
                case .apiIntegrationOAuth2CustomAppResponse(let value): try ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.coder.json(value)
                case .whatsAppAuthResponse(let value): try ElevenLabs.WhatsAppAuthResponse.coder.json(value)
                case .slackBotAuthResponse(let value): try ElevenLabs.SlackBotAuthResponse.coder.json(value)
                case .urlSecretAuthResponse(let value): try ElevenLabs.UrlSecretAuthResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ListAuthConnectionsResponse {
    public enum AuthConnections: Hashable, Sendable, JSON.Coded {
        indirect case oAuth2ClientCredsResponse(ElevenLabs.OAuth2ClientCredsResponse)
        indirect case refreshTokenAuthResponse(ElevenLabs.RefreshTokenAuthResponse)
        indirect case oAuth2PasswordGrantResponse(ElevenLabs.OAuth2PasswordGrantResponse)
        indirect case basicAuthResponse(ElevenLabs.BasicAuthResponse)
        indirect case bearerAuthResponse(ElevenLabs.BearerAuthResponse)
        indirect case oAuth2JwtResponse(ElevenLabs.OAuth2JWTResponse)
        indirect case privateKeyJwtResponse(ElevenLabs.PrivateKeyJWTResponse)
        indirect case mtlsAuthResponse(ElevenLabs.MTLSAuthResponse)
        indirect case customHeaderAuthResponse(ElevenLabs.CustomHeaderAuthResponse)
        indirect case apiIntegrationOAuth2AuthCodeResponse(ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse)
        indirect case apiIntegrationOAuth2CustomAppResponse(ElevenLabs.ApiIntegrationOAuth2CustomAppResponse)
        indirect case whatsAppAuthResponse(ElevenLabs.WhatsAppAuthResponse)
        indirect case slackBotAuthResponse(ElevenLabs.SlackBotAuthResponse)
        indirect case urlSecretAuthResponse(ElevenLabs.UrlSecretAuthResponse)
        case other(JSON)
    }
}
