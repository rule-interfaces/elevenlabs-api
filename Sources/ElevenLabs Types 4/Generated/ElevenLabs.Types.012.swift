import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiIntegrationOAuth2CustomAppResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.AuthType.apiIntegrationOauth2CustomApp)
        public let authType: ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.AuthType
        public var provider: String
        public var tokenUrl: String
        public var expiresAt: String
        public var integrationId: String
        public var credentialId: String
        public var clientId: String
        public var id: String
        public var scopes: [String]?
        public var scopeSeparator: String?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            tokenUrl: String,
            expiresAt: String,
            integrationId: String,
            credentialId: String,
            clientId: String,
            id: String,
            scopes: [String]? = nil,
            scopeSeparator: String? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.tokenUrl = tokenUrl
            self.expiresAt = expiresAt
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.clientId = clientId
            self.id = id
            self.scopes = scopes
            self.scopeSeparator = scopeSeparator
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .apiIntegrationOauth2CustomApp
        }

        private init(
            name: String,
            authType: ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.AuthType,
            provider: String,
            tokenUrl: String,
            expiresAt: String,
            integrationId: String,
            credentialId: String,
            clientId: String,
            id: String,
            scopes: [String]?,
            scopeSeparator: String?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.tokenUrl = tokenUrl
            self.expiresAt = expiresAt
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.clientId = clientId
            self.id = id
            self.scopes = scopes
            self.scopeSeparator = scopeSeparator
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.ApiIntegrationOAuth2CustomAppResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "refresh_failed": .refreshFailed
            case "revoked": .revoked
            case "credential_invalid": .credentialInvalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .refreshFailed: "refresh_failed"
        case .revoked: "revoked"
        case .credentialInvalid: "credential_invalid"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ApiIntegrationOAuth2CustomAppResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationOauth2CustomApp = "api_integration_oauth2_custom_app"
    }
}

extension ElevenLabs.ApiIntegrationOAuth2CustomAppResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
