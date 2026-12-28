import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshTokenAuthResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.RefreshTokenAuthResponse.AuthType.refreshTokenAuth)
        public let authType: ElevenLabs.RefreshTokenAuthResponse.AuthType
        public var provider: String
        public var clientId: String
        public var tokenUrl: String
        public var id: String
        public var scopes: [String]?
        public var extraParams: [String: String]?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.RefreshTokenAuthResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            clientId: String,
            tokenUrl: String,
            id: String,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.RefreshTokenAuthResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.id = id
            self.scopes = scopes
            self.extraParams = extraParams
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .refreshTokenAuth
        }

        private init(
            name: String,
            authType: ElevenLabs.RefreshTokenAuthResponse.AuthType,
            provider: String,
            clientId: String,
            tokenUrl: String,
            id: String,
            scopes: [String]?,
            extraParams: [String: String]?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.RefreshTokenAuthResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.id = id
            self.scopes = scopes
            self.extraParams = extraParams
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.RefreshTokenAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.RefreshTokenAuthResponse.Status {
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

extension ElevenLabs.RefreshTokenAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refreshTokenAuth = "refresh_token_auth"
    }
}

extension ElevenLabs.RefreshTokenAuthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
