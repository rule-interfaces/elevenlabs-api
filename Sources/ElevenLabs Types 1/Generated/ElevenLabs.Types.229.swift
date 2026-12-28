public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostCallWebhookDelivery: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.PostCallWebhookDelivery.Status
        public var attempts: Int64
        public var updatedAtUnixSecs: Int64
        public var reason: ElevenLabs.PostCallWebhookDelivery.Reason?
        public var httpStatusCode: Int64?
        public var webhookId: String?

        public init(
            status: ElevenLabs.PostCallWebhookDelivery.Status,
            attempts: Int64,
            updatedAtUnixSecs: Int64,
            reason: ElevenLabs.PostCallWebhookDelivery.Reason? = nil,
            httpStatusCode: Int64? = nil,
            webhookId: String? = nil
        ) {
            self.status = status
            self.attempts = attempts
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.reason = reason
            self.httpStatusCode = httpStatusCode
            self.webhookId = webhookId
        }
    }
}

extension ElevenLabs.PostCallWebhookDelivery.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivered": .delivered
            case "retrying": .retrying
            case "failed": .failed
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivered: "delivered"
        case .retrying: "retrying"
        case .failed: "failed"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PostCallWebhookDelivery.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_configured": .notConfigured
            case "webhook_disabled": .webhookDisabled
            case "webhook_auto_disabled": .webhookAutoDisabled
            case "webhook_not_found": .webhookNotFound
            case "configuration_error": .configurationError
            case "redaction_failed": .redactionFailed
            case "persistent_session": .persistentSession
            case "no_audio": .noAudio
            case "internal_error": .internalError
            case "timeout": .timeout
            case "connection_error": .connectionError
            case "http_error": .httpError
            case "retry_queue_full": .retryQueueFull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notConfigured: "not_configured"
        case .webhookDisabled: "webhook_disabled"
        case .webhookAutoDisabled: "webhook_auto_disabled"
        case .webhookNotFound: "webhook_not_found"
        case .configurationError: "configuration_error"
        case .redactionFailed: "redaction_failed"
        case .persistentSession: "persistent_session"
        case .noAudio: "no_audio"
        case .internalError: "internal_error"
        case .timeout: "timeout"
        case .connectionError: "connection_error"
        case .httpError: "http_error"
        case .retryQueueFull: "retry_queue_full"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PostCallWebhookDelivery {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivered
        case retrying
        case failed
        case skipped
        case other(String)
    }
}

extension ElevenLabs.PostCallWebhookDelivery {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notConfigured
        case webhookDisabled
        case webhookAutoDisabled
        case webhookNotFound
        case configurationError
        case redactionFailed
        case persistentSession
        case noAudio
        case internalError
        case timeout
        case connectionError
        case httpError
        case retryQueueFull
        case other(String)
    }
}
