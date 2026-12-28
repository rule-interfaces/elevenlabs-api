public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthConnections: AuthConnections.Interface, Sendable {
        public protocol Interface {
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ListAuthConnectionsResponse
            func create(
                _ request: ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.CreateBody
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Create
            func update(
                authConnectionId: String,
                _ request: ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.UpdateBody
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Update
            func delete(authConnectionId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/auth-connections"
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/auth-connections"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.CreateBody.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/workspace/auth-connections"
        \.authConnectionId
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.UpdateBody.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/workspace/auth-connections"
        \.authConnectionId
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createOAuth2ClientCredsRequest(ElevenLabs.CreateOAuth2ClientCredsRequest)
        indirect case createCustomHeaderAuthRequest(ElevenLabs.CreateCustomHeaderAuthRequest)
        indirect case createBasicAuthRequest(ElevenLabs.CreateBasicAuthRequest)
        indirect case createBearerAuthRequest(ElevenLabs.CreateBearerAuthRequest)
        indirect case createOAuth2JwtRequest(ElevenLabs.CreateOAuth2JWTRequest)
        indirect case createPrivateKeyJwtRequest(ElevenLabs.CreatePrivateKeyJWTRequest)
        indirect case createMtlsAuthRequest(ElevenLabs.CreateMTLSAuthRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Request {
    public enum UpdateBody: Hashable, Sendable, JSON.Coded {
        indirect case updateOAuth2ClientCredsRequest(ElevenLabs.UpdateOAuth2ClientCredsRequest)
        indirect case updateBasicAuthRequest(ElevenLabs.UpdateBasicAuthRequest)
        indirect case updateBearerAuthRequest(ElevenLabs.UpdateBearerAuthRequest)
        indirect case updateOAuth2JwtRequest(ElevenLabs.UpdateOAuth2JWTRequest)
        indirect case updateMtlsAuthRequest(ElevenLabs.UpdateMTLSAuthRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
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

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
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

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.CreateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("oauth2_jwt") { return .createOAuth2JwtRequest(try ElevenLabs.CreateOAuth2JWTRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("private_key_jwt") { return .createPrivateKeyJwtRequest(try ElevenLabs.CreatePrivateKeyJWTRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("oauth2_client_credentials") {
                    return .createOAuth2ClientCredsRequest(try ElevenLabs.CreateOAuth2ClientCredsRequest.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("custom_header_auth") { return .createCustomHeaderAuthRequest(try ElevenLabs.CreateCustomHeaderAuthRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("basic_auth") { return .createBasicAuthRequest(try ElevenLabs.CreateBasicAuthRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("mtls") { return .createMtlsAuthRequest(try ElevenLabs.CreateMTLSAuthRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("bearer_auth") { return .createBearerAuthRequest(try ElevenLabs.CreateBearerAuthRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createOAuth2ClientCredsRequest(let value): try ElevenLabs.CreateOAuth2ClientCredsRequest.coder.json(value)
                case .createCustomHeaderAuthRequest(let value): try ElevenLabs.CreateCustomHeaderAuthRequest.coder.json(value)
                case .createBasicAuthRequest(let value): try ElevenLabs.CreateBasicAuthRequest.coder.json(value)
                case .createBearerAuthRequest(let value): try ElevenLabs.CreateBearerAuthRequest.coder.json(value)
                case .createOAuth2JwtRequest(let value): try ElevenLabs.CreateOAuth2JWTRequest.coder.json(value)
                case .createPrivateKeyJwtRequest(let value): try ElevenLabs.CreatePrivateKeyJWTRequest.coder.json(value)
                case .createMtlsAuthRequest(let value): try ElevenLabs.CreateMTLSAuthRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Create {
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

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Request.UpdateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["auth_type"] == .string("oauth2_client_credentials") {
                    return .updateOAuth2ClientCredsRequest(try ElevenLabs.UpdateOAuth2ClientCredsRequest.coder.parse(json: json))
                }
                if json.isObject && json["auth_type"] == .string("basic_auth") { return .updateBasicAuthRequest(try ElevenLabs.UpdateBasicAuthRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("bearer_auth") { return .updateBearerAuthRequest(try ElevenLabs.UpdateBearerAuthRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("oauth2_jwt") { return .updateOAuth2JwtRequest(try ElevenLabs.UpdateOAuth2JWTRequest.coder.parse(json: json)) }
                if json.isObject && json["auth_type"] == .string("mtls") { return .updateMtlsAuthRequest(try ElevenLabs.UpdateMTLSAuthRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .updateOAuth2ClientCredsRequest(let value): try ElevenLabs.UpdateOAuth2ClientCredsRequest.coder.json(value)
                case .updateBasicAuthRequest(let value): try ElevenLabs.UpdateBasicAuthRequest.coder.json(value)
                case .updateBearerAuthRequest(let value): try ElevenLabs.UpdateBearerAuthRequest.coder.json(value)
                case .updateOAuth2JwtRequest(let value): try ElevenLabs.UpdateOAuth2JWTRequest.coder.json(value)
                case .updateMtlsAuthRequest(let value): try ElevenLabs.UpdateMTLSAuthRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuthConnections.Reply.Update {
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
