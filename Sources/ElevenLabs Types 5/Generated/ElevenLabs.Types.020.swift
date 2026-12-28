import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackBotAuthResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.SlackBotAuthResponse.AuthType.slackBotAuth)
        public let authType: ElevenLabs.SlackBotAuthResponse.AuthType
        @Absent(ElevenLabs.SlackBotAuthResponse.Provider.slack)
        public let provider: ElevenLabs.SlackBotAuthResponse.Provider
        public var id: String
        public var usedBy: ElevenLabs.AuthConnectionDependencies?
        public var status: ElevenLabs.SlackBotAuthResponse.Status?
        public var statusDetail: String?
        public var statusUpdatedAt: String?

        public init(
            name: String,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies? = nil,
            status: ElevenLabs.SlackBotAuthResponse.Status? = nil,
            statusDetail: String? = nil,
            statusUpdatedAt: String? = nil
        ) {
            self.name = name
            self.id = id
            self.usedBy = usedBy
            self.status = status
            self.statusDetail = statusDetail
            self.statusUpdatedAt = statusUpdatedAt
            self.authType = .slackBotAuth
            self.provider = .slack
        }

        private init(
            name: String,
            authType: ElevenLabs.SlackBotAuthResponse.AuthType,
            provider: ElevenLabs.SlackBotAuthResponse.Provider,
            id: String,
            usedBy: ElevenLabs.AuthConnectionDependencies?,
            status: ElevenLabs.SlackBotAuthResponse.Status?,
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

extension ElevenLabs.SlackBotAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension ElevenLabs.SlackBotAuthResponse.Provider {
    public var description: String { rawValue }
}

extension ElevenLabs.SlackBotAuthResponse.Status {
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

extension ElevenLabs.SlackBotAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slackBotAuth = "slack_bot_auth"
    }
}

extension ElevenLabs.SlackBotAuthResponse {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slack = "Slack"
    }
}

extension ElevenLabs.SlackBotAuthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case refreshFailed
        case revoked
        case credentialInvalid
        case other(String)
    }
}
