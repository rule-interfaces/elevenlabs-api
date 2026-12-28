import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2ClientCredsResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.OAuth2ClientCredsResponse.AuthType.oauth2ClientCredentials)
        public let authType: ElevenLabs.OAuth2ClientCredsResponse.AuthType
        public var provider: String
        public var clientId: String
        public var tokenUrl: String
        public var id: String
        public var scopes: [String]?
        public var extraParams: [String: String]?
        public var basicAuthInHeader: Bool?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.OAuth2ClientCredsResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?
        public var customHeaders: [String: String]?

        public init(
            name: String,
            provider: String,
            clientId: String,
            tokenUrl: String,
            id: String,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            basicAuthInHeader: Bool? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.OAuth2ClientCredsResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil,
            customHeaders: [String: String]? = nil
        ) {
            self.name = name
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.id = id
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.customHeaders = customHeaders
            self.authType = .oauth2ClientCredentials
        }

        private init(
            name: String,
            authType: ElevenLabs.OAuth2ClientCredsResponse.AuthType,
            provider: String,
            clientId: String,
            tokenUrl: String,
            id: String,
            scopes: [String]?,
            extraParams: [String: String]?,
            basicAuthInHeader: Bool?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.OAuth2ClientCredsResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?,
            customHeaders: [String: String]?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.id = id
            self.scopes = scopes
            self.extraParams = extraParams
            self.basicAuthInHeader = basicAuthInHeader
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.customHeaders = customHeaders
        }
    }
}

extension ElevenLabs.OAuth2ClientCredsResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.OAuth2ClientCredsResponse.Status {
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

extension ElevenLabs.OAuth2ClientCredsResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2ClientCredentials = "oauth2_client_credentials"
    }
}

extension ElevenLabs.OAuth2ClientCredsResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
