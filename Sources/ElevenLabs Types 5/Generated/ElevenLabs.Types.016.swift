import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2PasswordGrantResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.OAuth2PasswordGrantResponse.AuthType.oauth2PasswordGrant)
        public let authType: ElevenLabs.OAuth2PasswordGrantResponse.AuthType
        public var provider: String
        public var tokenUrl: String
        public var username: String
        public var credentialId: String
        public var id: String
        public var scopes: [String]?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.OAuth2PasswordGrantResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            tokenUrl: String,
            username: String,
            credentialId: String,
            id: String,
            scopes: [String]? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.OAuth2PasswordGrantResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.tokenUrl = tokenUrl
            self.username = username
            self.credentialId = credentialId
            self.id = id
            self.scopes = scopes
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .oauth2PasswordGrant
        }

        private init(
            name: String,
            authType: ElevenLabs.OAuth2PasswordGrantResponse.AuthType,
            provider: String,
            tokenUrl: String,
            username: String,
            credentialId: String,
            id: String,
            scopes: [String]?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.OAuth2PasswordGrantResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.tokenUrl = tokenUrl
            self.username = username
            self.credentialId = credentialId
            self.id = id
            self.scopes = scopes
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.OAuth2PasswordGrantResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.OAuth2PasswordGrantResponse.Status {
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

extension ElevenLabs.OAuth2PasswordGrantResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2PasswordGrant = "oauth2_password_grant"
    }
}

extension ElevenLabs.OAuth2PasswordGrantResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
