import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2JWTResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.OAuth2JWTResponse.AuthType.oauth2Jwt)
        public let authType: ElevenLabs.OAuth2JWTResponse.AuthType
        public var provider: String
        public var issuer: String
        public var audience: String
        public var subject: String
        public var tokenUrl: String
        public var id: String
        public var algorithm: ElevenLabs.OAuth2JWTResponse.Algorithm?
        public var keyId: String?
        public var expirationSeconds: Int64?
        public var extraParams: [String: String]?
        public var extraHeaders: [String: String]?
        public var scopes: [String]?
        public var tokenResponseField: ElevenLabs.OAuth2JWTResponse.TokenResponseField?
        public var jwtUsage: ElevenLabs.OAuth2JWTResponse.JwtUsage?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.OAuth2JWTResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            tokenUrl: String,
            id: String,
            algorithm: ElevenLabs.OAuth2JWTResponse.Algorithm? = nil,
            keyId: String? = nil,
            expirationSeconds: Int64? = nil,
            extraParams: [String: String]? = nil,
            extraHeaders: [String: String]? = nil,
            scopes: [String]? = nil,
            tokenResponseField: ElevenLabs.OAuth2JWTResponse.TokenResponseField? = nil,
            jwtUsage: ElevenLabs.OAuth2JWTResponse.JwtUsage? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.OAuth2JWTResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.tokenUrl = tokenUrl
            self.id = id
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
            self.scopes = scopes
            self.tokenResponseField = tokenResponseField
            self.jwtUsage = jwtUsage
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .oauth2Jwt
        }

        private init(
            name: String,
            authType: ElevenLabs.OAuth2JWTResponse.AuthType,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            tokenUrl: String,
            id: String,
            algorithm: ElevenLabs.OAuth2JWTResponse.Algorithm?,
            keyId: String?,
            expirationSeconds: Int64?,
            extraParams: [String: String]?,
            extraHeaders: [String: String]?,
            scopes: [String]?,
            tokenResponseField: ElevenLabs.OAuth2JWTResponse.TokenResponseField?,
            jwtUsage: ElevenLabs.OAuth2JWTResponse.JwtUsage?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.OAuth2JWTResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.tokenUrl = tokenUrl
            self.id = id
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
            self.scopes = scopes
            self.tokenResponseField = tokenResponseField
            self.jwtUsage = jwtUsage
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.OAuth2JWTResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.OAuth2JWTResponse.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OAuth2JWTResponse.TokenResponseField {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_token": .accessToken
            case "id_token": .idToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessToken: "access_token"
        case .idToken: "id_token"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OAuth2JWTResponse.JwtUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_grant": .authorizationGrant
            case "client_authentication": .clientAuthentication
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationGrant: "authorization_grant"
        case .clientAuthentication: "client_authentication"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OAuth2JWTResponse.Status {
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

extension ElevenLabs.OAuth2JWTResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2Jwt = "oauth2_jwt"
    }
}

extension ElevenLabs.OAuth2JWTResponse {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case rs256
        case rs384
        case rs512
        case ps256
        case ps384
        case ps512
        case other(String)
    }
}

extension ElevenLabs.OAuth2JWTResponse {
    public enum TokenResponseField: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case idToken
        case other(String)
    }
}

extension ElevenLabs.OAuth2JWTResponse {
    public enum JwtUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationGrant
        case clientAuthentication
        case other(String)
    }
}

extension ElevenLabs.OAuth2JWTResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
