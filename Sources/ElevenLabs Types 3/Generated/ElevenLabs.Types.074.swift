public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var amountDueCents: Int64
        public var discounts: [ElevenLabs.DiscountResponseModel]
        public var nextPaymentAttemptUnix: Int64
        public var paymentIntentStatusses: [ElevenLabs.InvoiceResponseModel.PaymentIntentStatusses]
        public var subtotalCents: Int64?
        public var taxCents: Int64?
        public var discountPercentOff: Double?
        public var discountAmountOff: Double?
        public var paymentIntentStatus: ElevenLabs.InvoiceResponseModel.PaymentIntentStatus?

        public init(
            amountDueCents: Int64,
            discounts: [ElevenLabs.DiscountResponseModel],
            nextPaymentAttemptUnix: Int64,
            paymentIntentStatusses: [ElevenLabs.InvoiceResponseModel.PaymentIntentStatusses],
            subtotalCents: Int64? = nil,
            taxCents: Int64? = nil,
            discountPercentOff: Double? = nil,
            discountAmountOff: Double? = nil,
            paymentIntentStatus: ElevenLabs.InvoiceResponseModel.PaymentIntentStatus? = nil
        ) {
            self.amountDueCents = amountDueCents
            self.discounts = discounts
            self.nextPaymentAttemptUnix = nextPaymentAttemptUnix
            self.paymentIntentStatusses = paymentIntentStatusses
            self.subtotalCents = subtotalCents
            self.taxCents = taxCents
            self.discountPercentOff = discountPercentOff
            self.discountAmountOff = discountAmountOff
            self.paymentIntentStatus = paymentIntentStatus
        }
    }
}

extension ElevenLabs.InvoiceResponseModel.PaymentIntentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "processing": .processing
            case "requires_action": .requiresAction
            case "requires_capture": .requiresCapture
            case "requires_confirmation": .requiresConfirmation
            case "requires_payment_method": .requiresPaymentMethod
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .processing: "processing"
        case .requiresAction: "requires_action"
        case .requiresCapture: "requires_capture"
        case .requiresConfirmation: "requires_confirmation"
        case .requiresPaymentMethod: "requires_payment_method"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InvoiceResponseModel.PaymentIntentStatusses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "processing": .processing
            case "requires_action": .requiresAction
            case "requires_capture": .requiresCapture
            case "requires_confirmation": .requiresConfirmation
            case "requires_payment_method": .requiresPaymentMethod
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .processing: "processing"
        case .requiresAction: "requires_action"
        case .requiresCapture: "requires_capture"
        case .requiresConfirmation: "requires_confirmation"
        case .requiresPaymentMethod: "requires_payment_method"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.InvoiceResponseModel {
    public enum PaymentIntentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case processing
        case requiresAction
        case requiresCapture
        case requiresConfirmation
        case requiresPaymentMethod
        case succeeded
        case other(String)
    }
}

extension ElevenLabs.InvoiceResponseModel {
    public enum PaymentIntentStatusses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case processing
        case requiresAction
        case requiresCapture
        case requiresConfirmation
        case requiresPaymentMethod
        case succeeded
        case other(String)
    }
}
