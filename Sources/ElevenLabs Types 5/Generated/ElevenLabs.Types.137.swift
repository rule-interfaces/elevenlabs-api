public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionResellerBillingPeriod: Hashable, Sendable, JSON.Coded {
        public var billingCycleId: String
        public var startUnix: Int64
        public var endUnix: Int64
        public var closedBy: ElevenLabs.ReceptionResellerBillingPeriod.ClosedBy
        public var tier: ElevenLabs.ResellerPeriodTier
        public var counters: ElevenLabs.ResellerPeriodCounters
        public var billingPeriod: ElevenLabs.ReceptionResellerBillingPeriod.BillingPeriod?

        public init(
            billingCycleId: String,
            startUnix: Int64,
            endUnix: Int64,
            closedBy: ElevenLabs.ReceptionResellerBillingPeriod.ClosedBy,
            tier: ElevenLabs.ResellerPeriodTier,
            counters: ElevenLabs.ResellerPeriodCounters,
            billingPeriod: ElevenLabs.ReceptionResellerBillingPeriod.BillingPeriod? = nil
        ) {
            self.billingCycleId = billingCycleId
            self.startUnix = startUnix
            self.endUnix = endUnix
            self.closedBy = closedBy
            self.tier = tier
            self.counters = counters
            self.billingPeriod = billingPeriod
        }
    }
}

extension ElevenLabs.ReceptionResellerBillingPeriod.BillingPeriod {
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

extension ElevenLabs.ReceptionResellerBillingPeriod.ClosedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new_subscription": .newSubscription
            case "renewal": .renewal
            case "tier_change": .tierChange
            case "annual_refresh": .annualRefresh
            case "trial": .trial
            case "admin": .admin
            case "subscription_ended": .subscriptionEnded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newSubscription: "new_subscription"
        case .renewal: "renewal"
        case .tierChange: "tier_change"
        case .annualRefresh: "annual_refresh"
        case .trial: "trial"
        case .admin: "admin"
        case .subscriptionEnded: "subscription_ended"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionResellerBillingPeriod {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case _3MonthPeriod
        case _6MonthPeriod
        case annualPeriod
        case other(String)
    }
}

extension ElevenLabs.ReceptionResellerBillingPeriod {
    public enum ClosedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newSubscription
        case renewal
        case tierChange
        case annualRefresh
        case trial
        case admin
        case subscriptionEnded
        case other(String)
    }
}
