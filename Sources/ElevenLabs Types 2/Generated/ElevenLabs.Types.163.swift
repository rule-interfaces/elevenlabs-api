public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWorkspaceSubscription: Hashable, Sendable, JSON.Coded {
        public var tierId: String
        public var billingPeriodEndUnix: Int64
        public var subscriptionPriceUsd: Double?
        public var billingPeriod: ElevenLabs.ResellerWorkspaceSubscription.BillingPeriod?
        public var cancelAtUnix: Int64?
        public var pendingDowngradeTier: String?
        public var pendingDowngradeAtUnix: Int64?

        public init(
            tierId: String,
            billingPeriodEndUnix: Int64,
            subscriptionPriceUsd: Double? = nil,
            billingPeriod: ElevenLabs.ResellerWorkspaceSubscription.BillingPeriod? = nil,
            cancelAtUnix: Int64? = nil,
            pendingDowngradeTier: String? = nil,
            pendingDowngradeAtUnix: Int64? = nil
        ) {
            self.tierId = tierId
            self.billingPeriodEndUnix = billingPeriodEndUnix
            self.subscriptionPriceUsd = subscriptionPriceUsd
            self.billingPeriod = billingPeriod
            self.cancelAtUnix = cancelAtUnix
            self.pendingDowngradeTier = pendingDowngradeTier
            self.pendingDowngradeAtUnix = pendingDowngradeAtUnix
        }
    }
}

extension ElevenLabs.ResellerWorkspaceSubscription.BillingPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly_period": .monthlyPeriod
            case "annual_period": .annualPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthlyPeriod: "monthly_period"
        case .annualPeriod: "annual_period"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ResellerWorkspaceSubscription {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case annualPeriod
        case other(String)
    }
}
