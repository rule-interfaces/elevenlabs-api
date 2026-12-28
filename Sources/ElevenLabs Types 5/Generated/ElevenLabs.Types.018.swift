import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateKeyJWTResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.PrivateKeyJWTResponse.AuthType.privateKeyJwt)
        public let authType: ElevenLabs.PrivateKeyJWTResponse.AuthType
        public var provider: String
        public var issuer: String
        public var audience: String
        public var subject: String
        public var id: String
        public var algorithm: ElevenLabs.PrivateKeyJWTResponse.Algorithm?
        public var keyId: String?
        public var expirationSeconds: Int64?
        public var extraParams: [String: String]?
        public var extraHeaders: [String: String]?
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.PrivateKeyJWTResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            id: String,
            algorithm: ElevenLabs.PrivateKeyJWTResponse.Algorithm? = nil,
            keyId: String? = nil,
            expirationSeconds: Int64? = nil,
            extraParams: [String: String]? = nil,
            extraHeaders: [String: String]? = nil,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.PrivateKeyJWTResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.id = id
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .privateKeyJwt
        }

        private init(
            name: String,
            authType: ElevenLabs.PrivateKeyJWTResponse.AuthType,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            id: String,
            algorithm: ElevenLabs.PrivateKeyJWTResponse.Algorithm?,
            keyId: String?,
            expirationSeconds: Int64?,
            extraParams: [String: String]?,
            extraHeaders: [String: String]?,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.PrivateKeyJWTResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.id = id
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.PrivateKeyJWTResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.PrivateKeyJWTResponse.Algorithm {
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

extension ElevenLabs.PrivateKeyJWTResponse.Status {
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

extension ElevenLabs.PrivateKeyJWTResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case privateKeyJwt = "private_key_jwt"
    }
}

extension ElevenLabs.PrivateKeyJWTResponse {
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

extension ElevenLabs.PrivateKeyJWTResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
