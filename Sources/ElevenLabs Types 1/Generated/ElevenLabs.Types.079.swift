import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingSubscriptionSwitchResponseModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PendingSubscriptionSwitchResponseModel.Kind.change)
        public let kind: ElevenLabs.PendingSubscriptionSwitchResponseModel.Kind
        public var nextTier: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextTier
        public var nextBillingPeriod: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextBillingPeriod
        public var timestampSeconds: Int64

        public init(
            nextTier: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextTier,
            nextBillingPeriod: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextBillingPeriod,
            timestampSeconds: Int64
        ) {
            self.nextTier = nextTier
            self.nextBillingPeriod = nextBillingPeriod
            self.timestampSeconds = timestampSeconds
            self.kind = .change
        }

        private init(
            kind: ElevenLabs.PendingSubscriptionSwitchResponseModel.Kind,
            nextTier: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextTier,
            nextBillingPeriod: ElevenLabs.PendingSubscriptionSwitchResponseModel.NextBillingPeriod,
            timestampSeconds: Int64
        ) {
            self.kind = kind
            self.nextTier = nextTier
            self.nextBillingPeriod = nextBillingPeriod
            self.timestampSeconds = timestampSeconds
        }
    }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel.NextTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "starter": .starter
            case "go": .go
            case "creator": .creator
            case "pro": .pro
            case "growing_business": .growingBusiness
            case "scale_2024_08_10": .scale20240810
            case "grant_tier_1_2025_07_23": .grantTier120250723
            case "grant_tier_2_2025_07_23": .grantTier220250723
            case "grant": .grant
            case "trial": .trial
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .starter: "starter"
        case .go: "go"
        case .creator: "creator"
        case .pro: "pro"
        case .growingBusiness: "growing_business"
        case .scale20240810: "scale_2024_08_10"
        case .grantTier120250723: "grant_tier_1_2025_07_23"
        case .grantTier220250723: "grant_tier_2_2025_07_23"
        case .grant: "grant"
        case .trial: "trial"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel.NextBillingPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly_period": .monthlyPeriod
            case "3_month_period": ._3MonthPeriod
            case "6_month_period": ._6MonthPeriod
            case "annual_period": .annualPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthlyPeriod: "monthly_period"
        case ._3MonthPeriod: "3_month_period"
        case ._6MonthPeriod: "6_month_period"
        case .annualPeriod: "annual_period"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case change
    }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel {
    public enum NextTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case starter
        case go
        case creator
        case pro
        case growingBusiness
        case scale20240810
        case grantTier120250723
        case grantTier220250723
        case grant
        case trial
        case enterprise
        case other(String)
    }
}

extension ElevenLabs.PendingSubscriptionSwitchResponseModel {
    public enum NextBillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case _3MonthPeriod
        case _6MonthPeriod
        case annualPeriod
        case other(String)
    }
}
