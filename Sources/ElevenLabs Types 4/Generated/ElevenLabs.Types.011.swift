import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiIntegrationOAuth2AuthCodeResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.AuthType.apiIntegrationOauth2AuthCode)
        public let authType: ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.AuthType
        public var provider: String
        public var tokenUrl: String
        public var expiresAt: String
        public var integrationId: String
        public var credentialId: String
        public var id: String
        public var scopes: [String]?
        public var scopeSeparator: String?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            tokenUrl: String,
            expiresAt: String,
            integrationId: String,
            credentialId: String,
            id: String,
            scopes: [String]? = nil,
            scopeSeparator: String? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.tokenUrl = tokenUrl
            self.expiresAt = expiresAt
            self.integrationId = integrationId
            self.credentialId = credentialId
            self.id = id
            self.scopes = scopes
            self.scopeSeparator = scopeSeparator
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .apiIntegrationOauth2AuthCode
        }

        private init(
            name: String,
            authType: ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.AuthType,
            provider: String,
            tokenUrl: String,
            expiresAt: String,
            integrationId: String,
            credentialId: String,
            id: String,
            scopes: [String]?,
            scopeSeparator: String?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.Status?,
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

extension ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse.Status {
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

extension ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationOauth2AuthCode = "api_integration_oauth2_auth_code"
    }
}

extension ElevenLabs.ApiIntegrationOAuth2AuthCodeResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
