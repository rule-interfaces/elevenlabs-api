public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncConversationMetadata: Hashable, Sendable, JSON.Coded {
        public var deliveryStatus: ElevenLabs.AsyncConversationMetadata.DeliveryStatus
        public var deliveryTimestamp: Int64
        public var externalSystem: String
        public var externalId: String
        public var deliveryError: String?
        public var externalLink: String?
        public var retryCount: Int64?
        public var lastRetryTimestamp: Int64?
        public var lastProcessedExternalMessageId: String?
        public var integrationTriggerId: String?
        public var platformMetadata: ElevenLabs.AsyncConversationMetadata.PlatformMetadata?

        public init(
            deliveryStatus: ElevenLabs.AsyncConversationMetadata.DeliveryStatus,
            deliveryTimestamp: Int64,
            externalSystem: String,
            externalId: String,
            deliveryError: String? = nil,
            externalLink: String? = nil,
            retryCount: Int64? = nil,
            lastRetryTimestamp: Int64? = nil,
            lastProcessedExternalMessageId: String? = nil,
            integrationTriggerId: String? = nil,
            platformMetadata: ElevenLabs.AsyncConversationMetadata.PlatformMetadata? = nil
        ) {
            self.deliveryStatus = deliveryStatus
            self.deliveryTimestamp = deliveryTimestamp
            self.externalSystem = externalSystem
            self.externalId = externalId
            self.deliveryError = deliveryError
            self.externalLink = externalLink
            self.retryCount = retryCount
            self.lastRetryTimestamp = lastRetryTimestamp
            self.lastProcessedExternalMessageId = lastProcessedExternalMessageId
            self.integrationTriggerId = integrationTriggerId
            self.platformMetadata = platformMetadata
        }
    }
}

extension ElevenLabs.AsyncConversationMetadata.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "success": .success
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .success: "success"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AsyncConversationMetadata.PlatformMetadata {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["conversation_initiation_source"] == .string("slack_integration") {
                    return .slackPlatformMetadata(try ElevenLabs.SlackPlatformMetadata.coder.parse(json: json))
                }
                if json.isObject && json["conversation_initiation_source"] == .string("plain_integration") {
                    return .plainPlatformMetadata(try ElevenLabs.PlainPlatformMetadata.coder.parse(json: json))
                }
                if json.isObject && json["conversation_initiation_source"] == .string("zendesk_integration") {
                    return .zendeskPlatformMetadata(try ElevenLabs.ZendeskPlatformMetadata.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .plainPlatformMetadata(let value): try ElevenLabs.PlainPlatformMetadata.coder.json(value)
                case .zendeskPlatformMetadata(let value): try ElevenLabs.ZendeskPlatformMetadata.coder.json(value)
                case .slackPlatformMetadata(let value): try ElevenLabs.SlackPlatformMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AsyncConversationMetadata {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case other(String)
    }
}

extension ElevenLabs.AsyncConversationMetadata {
    public enum PlatformMetadata: Hashable, Sendable, JSON.Coded {
        indirect case plainPlatformMetadata(ElevenLabs.PlainPlatformMetadata)
        indirect case zendeskPlatformMetadata(ElevenLabs.ZendeskPlatformMetadata)
        indirect case slackPlatformMetadata(ElevenLabs.SlackPlatformMetadata)
        case other(JSON)
    }
}
