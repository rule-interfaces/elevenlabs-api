import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BearerAuthResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.BearerAuthResponse.AuthType.bearerAuth)
        public let authType: ElevenLabs.BearerAuthResponse.AuthType
        public var provider: String
        public var id: String
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.BearerAuthResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            provider: String,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.BearerAuthResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.provider = provider
            self.id = id
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .bearerAuth
        }

        private init(
            name: String,
            authType: ElevenLabs.BearerAuthResponse.AuthType,
            provider: String,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.BearerAuthResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.id = id
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.BearerAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.BearerAuthResponse.Status {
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

extension ElevenLabs.BearerAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearerAuth = "bearer_auth"
    }
}

extension ElevenLabs.BearerAuthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
