public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderResponse: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var name: String
        public var state: ElevenLabs.OrderResponse.State
        public var items: [ElevenLabs.OrderItemInfo]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var totalAmountUsd: Double?
        public var sandbox: Bool?
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var paidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cancelReason: String?

        public init(
            orderId: String,
            name: String,
            state: ElevenLabs.OrderResponse.State,
            items: [ElevenLabs.OrderItemInfo],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            totalAmountUsd: Double? = nil,
            sandbox: Bool? = nil,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            paidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cancelReason: String? = nil
        ) {
            self.orderId = orderId
            self.name = name
            self.state = state
            self.items = items
            self.createdAt = createdAt
            self.totalAmountUsd = totalAmountUsd
            self.sandbox = sandbox
            self.submittedAt = submittedAt
            self.paidAt = paidAt
            self.acceptedAt = acceptedAt
            self.completedAt = completedAt
            self.cancelReason = cancelReason
        }
    }
}

extension ElevenLabs.OrderResponse.State {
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

extension ElevenLabs.OrderResponse {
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
