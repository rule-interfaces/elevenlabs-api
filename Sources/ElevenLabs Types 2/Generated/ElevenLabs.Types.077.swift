public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisionResellerWorkspaceSubscription: Hashable, Sendable, JSON.Coded {
        public var tierId: String
        public var billingPeriod: ElevenLabs.ProvisionResellerWorkspaceSubscription.BillingPeriod?

        public init(tierId: String, billingPeriod: ElevenLabs.ProvisionResellerWorkspaceSubscription.BillingPeriod? = nil) {
            self.tierId = tierId
            self.billingPeriod = billingPeriod
        }
    }
}

extension ElevenLabs.ProvisionResellerWorkspaceSubscription.BillingPeriod {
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

extension ElevenLabs.ProvisionResellerWorkspaceSubscription {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case annualPeriod
        case other(String)
    }
}
