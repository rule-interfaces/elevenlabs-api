import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePrivateKeyJWTRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.CreatePrivateKeyJWTRequest.AuthType.privateKeyJwt)
        public let authType: ElevenLabs.CreatePrivateKeyJWTRequest.AuthType
        public var provider: String
        public var issuer: String
        public var audience: String
        public var subject: String
        public var secretKey: String
        public var algorithm: ElevenLabs.CreatePrivateKeyJWTRequest.Algorithm?
        public var keyId: String?
        public var expirationSeconds: Int64?
        public var extraParams: [String: String]?
        public var extraHeaders: [String: String]?

        public init(
            name: String,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            secretKey: String,
            algorithm: ElevenLabs.CreatePrivateKeyJWTRequest.Algorithm? = nil,
            keyId: String? = nil,
            expirationSeconds: Int64? = nil,
            extraParams: [String: String]? = nil,
            extraHeaders: [String: String]? = nil
        ) {
            self.name = name
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.secretKey = secretKey
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
            self.authType = .privateKeyJwt
        }

        private init(
            name: String,
            authType: ElevenLabs.CreatePrivateKeyJWTRequest.AuthType,
            provider: String,
            issuer: String,
            audience: String,
            subject: String,
            secretKey: String,
            algorithm: ElevenLabs.CreatePrivateKeyJWTRequest.Algorithm?,
            keyId: String?,
            expirationSeconds: Int64?,
            extraParams: [String: String]?,
            extraHeaders: [String: String]?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.issuer = issuer
            self.audience = audience
            self.subject = subject
            self.secretKey = secretKey
            self.algorithm = algorithm
            self.keyId = keyId
            self.expirationSeconds = expirationSeconds
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
        }
    }
}

extension ElevenLabs.CreatePrivateKeyJWTRequest.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreatePrivateKeyJWTRequest.Algorithm {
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

extension ElevenLabs.CreatePrivateKeyJWTRequest {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case privateKeyJwt = "private_key_jwt"
    }
}

extension ElevenLabs.CreatePrivateKeyJWTRequest {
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
