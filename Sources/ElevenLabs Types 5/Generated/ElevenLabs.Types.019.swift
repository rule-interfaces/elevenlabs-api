import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppAuthResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.WhatsAppAuthResponse.AuthType.whatsappAuth)
        public let authType: ElevenLabs.WhatsAppAuthResponse.AuthType
        @Absent(ElevenLabs.WhatsAppAuthResponse.Provider.whatsapp)
        public let provider: ElevenLabs.WhatsAppAuthResponse.Provider
        public var phoneNumberId: String
        public var id: String
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.WhatsAppAuthResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            phoneNumberId: String,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.WhatsAppAuthResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.phoneNumberId = phoneNumberId
            self.id = id
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .whatsappAuth
            self.provider = .whatsapp
        }

        private init(
            name: String,
            authType: ElevenLabs.WhatsAppAuthResponse.AuthType,
            provider: ElevenLabs.WhatsAppAuthResponse.Provider,
            phoneNumberId: String,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.WhatsAppAuthResponse.Status?,
            statusDetail: String?,
            statusUpdatedAt: String?
        ) {
            self.name = name
            self.authType = authType
            self.provider = provider
            self.phoneNumberId = phoneNumberId
            self.id = id
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
        }
    }
}

extension ElevenLabs.WhatsAppAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppAuthResponse.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppAuthResponse.Status {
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

extension ElevenLabs.WhatsAppAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsappAuth = "whatsapp_auth"
    }
}

extension ElevenLabs.WhatsAppAuthResponse {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case whatsapp
    }
}

extension ElevenLabs.WhatsAppAuthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
