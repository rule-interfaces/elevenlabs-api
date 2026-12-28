public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookSendResultResponseModel: Hashable, Sendable, JSON.Coded {
        public var deliveryId: String
        public var outcome: ElevenLabs.WebhookSendResultResponseModel.Outcome
        public var responseCode: Int64?
        public var latencyMs: Int64?
        public var responseContentType: String?
        public var responseBodyBytes: Int64?
        public var failureOrigin: String?

        public init(
            deliveryId: String,
            outcome: ElevenLabs.WebhookSendResultResponseModel.Outcome,
            responseCode: Int64? = nil,
            latencyMs: Int64? = nil,
            responseContentType: String? = nil,
            responseBodyBytes: Int64? = nil,
            failureOrigin: String? = nil
        ) {
            self.deliveryId = deliveryId
            self.outcome = outcome
            self.responseCode = responseCode
            self.latencyMs = latencyMs
            self.responseContentType = responseContentType
            self.responseBodyBytes = responseBodyBytes
            self.failureOrigin = failureOrigin
        }
    }
}

extension ElevenLabs.WebhookSendResultResponseModel.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delivered": .delivered
            case "failed_retry_scheduled": .failedRetryScheduled
            case "failed_exhausted": .failedExhausted
            case "failed_no_retry": .failedNoRetry
            case "failed_retry_error": .failedRetryError
            case "dropped_queue_full": .droppedQueueFull
            case "dropped_payload_too_large": .droppedPayloadTooLarge
            case "skipped_disabled": .skippedDisabled
            case "not_sent_configuration": .notSentConfiguration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivered: "delivered"
        case .failedRetryScheduled: "failed_retry_scheduled"
        case .failedExhausted: "failed_exhausted"
        case .failedNoRetry: "failed_no_retry"
        case .failedRetryError: "failed_retry_error"
        case .droppedQueueFull: "dropped_queue_full"
        case .droppedPayloadTooLarge: "dropped_payload_too_large"
        case .skippedDisabled: "skipped_disabled"
        case .notSentConfiguration: "not_sent_configuration"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WebhookSendResultResponseModel {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivered
        case failedRetryScheduled
        case failedExhausted
        case failedNoRetry
        case failedRetryError
        case droppedQueueFull
        case droppedPayloadTooLarge
        case skippedDisabled
        case notSentConfiguration
        case other(String)
    }
}
