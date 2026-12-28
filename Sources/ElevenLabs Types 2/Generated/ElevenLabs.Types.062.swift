public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitOrderResponse: Hashable, Sendable, JSON.Coded {
        public var orderId: String
        public var state: ElevenLabs.SubmitOrderResponse.State
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(orderId: String, state: ElevenLabs.SubmitOrderResponse.State, submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.orderId = orderId
            self.state = state
            self.submittedAt = submittedAt
        }
    }
}

extension ElevenLabs.SubmitOrderResponse.State {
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

extension ElevenLabs.SubmitOrderResponse {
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
