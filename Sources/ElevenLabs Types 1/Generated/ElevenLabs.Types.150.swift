public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeadDeliveryView: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.LeadDeliveryView.Status
        public var stage: ElevenLabs.LeadDeliveryView.Stage
        public var sentAtUnix: Int64?
        public var deliveredAtUnix: Int64?
        public var readAtUnix: Int64?
        public var repliedAtUnix: Int64?
        public var failedAtUnix: Int64?
        public var errorMessage: String?

        public init(
            status: ElevenLabs.LeadDeliveryView.Status,
            stage: ElevenLabs.LeadDeliveryView.Stage,
            sentAtUnix: Int64? = nil,
            deliveredAtUnix: Int64? = nil,
            readAtUnix: Int64? = nil,
            repliedAtUnix: Int64? = nil,
            failedAtUnix: Int64? = nil,
            errorMessage: String? = nil
        ) {
            self.status = status
            self.stage = stage
            self.sentAtUnix = sentAtUnix
            self.deliveredAtUnix = deliveredAtUnix
            self.readAtUnix = readAtUnix
            self.repliedAtUnix = repliedAtUnix
            self.failedAtUnix = failedAtUnix
            self.errorMessage = errorMessage
        }
    }
}

extension ElevenLabs.LeadDeliveryView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "dispatched": .dispatched
            case "initiated": .initiated
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            case "voicemail": .voicemail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .dispatched: "dispatched"
        case .initiated: "initiated"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .voicemail: "voicemail"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.LeadDeliveryView.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sent": .sent
            case "delivered": .delivered
            case "read": .read
            case "replied": .replied
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .sent: "sent"
        case .delivered: "delivered"
        case .read: "read"
        case .replied: "replied"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.LeadDeliveryView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case dispatched
        case initiated
        case inProgress
        case completed
        case failed
        case cancelled
        case voicemail
        case other(String)
    }
}

extension ElevenLabs.LeadDeliveryView {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case read
        case replied
        case failed
        case other(String)
    }
}
