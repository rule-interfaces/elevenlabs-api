public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderSummary: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var name: String
        public var state: ElevenLabs.OrderSummary.State
        public var totalAmountUsd: Double?
        public var sandbox: Bool?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cancelReason: String?

        public init(
            orderId: String,
            name: String,
            state: ElevenLabs.OrderSummary.State,
            totalAmountUsd: Double? = nil,
            sandbox: Bool? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancelReason: String? = nil
        ) {
            self.orderId = orderId
            self.name = name
            self.state = state
            self.totalAmountUsd = totalAmountUsd
            self.sandbox = sandbox
            self.submittedAt = submittedAt
            self.updatedAt = updatedAt
            self.cancelReason = cancelReason
        }
    }
}

extension ElevenLabs.OrderSummary.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "submitted": .submitted
            case "paid": .paid
            case "accepted": .accepted
            case "rejected": .rejected
            case "done": .done
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            case "expired": .expired
            case "merged": .merged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .submitted: "submitted"
        case .paid: "paid"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .done: "done"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .expired: "expired"
        case .merged: "merged"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OrderSummary {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case submitted
        case paid
        case accepted
        case rejected
        case done
        case cancelling
        case cancelled
        case expired
        case merged
        case other(String)
    }
}
