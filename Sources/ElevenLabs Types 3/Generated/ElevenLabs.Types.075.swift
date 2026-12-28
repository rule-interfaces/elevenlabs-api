public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionResponseModel: Hashable, Sendable, JSON.Coded {
        public var tier: String
        public var characterCount: Int64
        public var characterLimit: Int64
        public var maxCreditLimitExtension: ElevenLabs.SubscriptionResponseModel.MaxCreditLimitExtension
        public var canExtendCharacterLimit: Bool
        public var allowedToExtendCharacterLimit: Bool
        public var voiceSlotsUsed: Int64
        public var professionalVoiceSlotsUsed: Int64
        public var professionalVoiceSlotsUsedInWorkspace: Int64
        public var voiceLimit: Int64
        public var voiceAddEditCounter: Int64
        public var professionalVoiceLimit: Int64
        public var canExtendVoiceLimit: Bool
        public var canUseInstantVoiceCloning: Bool
        public var canUseProfessionalVoiceCloning: Bool
        public var currentOverage: ElevenLabs.Price
        public var status: ElevenLabs.SubscriptionResponseModel.Status
        public var maxCharacterLimitExtension: Int64?
        public var nextCharacterCountResetUnix: Int64?
        public var maxVoiceAddEdits: Int64?
        public var currency: ElevenLabs.SubscriptionResponseModel.Currency?
        public var billingPeriod: ElevenLabs.SubscriptionResponseModel.BillingPeriod?
        public var characterRefreshPeriod: ElevenLabs.SubscriptionResponseModel.CharacterRefreshPeriod?

        public init(
            tier: String,
            characterCount: Int64,
            characterLimit: Int64,
            maxCreditLimitExtension: ElevenLabs.SubscriptionResponseModel.MaxCreditLimitExtension,
            canExtendCharacterLimit: Bool,
            allowedToExtendCharacterLimit: Bool,
            voiceSlotsUsed: Int64,
            professionalVoiceSlotsUsed: Int64,
            professionalVoiceSlotsUsedInWorkspace: Int64,
            voiceLimit: Int64,
            voiceAddEditCounter: Int64,
            professionalVoiceLimit: Int64,
            canExtendVoiceLimit: Bool,
            canUseInstantVoiceCloning: Bool,
            canUseProfessionalVoiceCloning: Bool,
            currentOverage: ElevenLabs.Price,
            status: ElevenLabs.SubscriptionResponseModel.Status,
            maxCharacterLimitExtension: Int64? = nil,
            nextCharacterCountResetUnix: Int64? = nil,
            maxVoiceAddEdits: Int64? = nil,
            currency: ElevenLabs.SubscriptionResponseModel.Currency? = nil,
            billingPeriod: ElevenLabs.SubscriptionResponseModel.BillingPeriod? = nil,
            characterRefreshPeriod: ElevenLabs.SubscriptionResponseModel.CharacterRefreshPeriod? = nil
        ) {
            self.tier = tier
            self.characterCount = characterCount
            self.characterLimit = characterLimit
            self.maxCreditLimitExtension = maxCreditLimitExtension
            self.canExtendCharacterLimit = canExtendCharacterLimit
            self.allowedToExtendCharacterLimit = allowedToExtendCharacterLimit
            self.voiceSlotsUsed = voiceSlotsUsed
            self.professionalVoiceSlotsUsed = professionalVoiceSlotsUsed
            self.professionalVoiceSlotsUsedInWorkspace = professionalVoiceSlotsUsedInWorkspace
            self.voiceLimit = voiceLimit
            self.voiceAddEditCounter = voiceAddEditCounter
            self.professionalVoiceLimit = professionalVoiceLimit
            self.canExtendVoiceLimit = canExtendVoiceLimit
            self.canUseInstantVoiceCloning = canUseInstantVoiceCloning
            self.canUseProfessionalVoiceCloning = canUseProfessionalVoiceCloning
            self.currentOverage = currentOverage
            self.status = status
            self.maxCharacterLimitExtension = maxCharacterLimitExtension
            self.nextCharacterCountResetUnix = nextCharacterCountResetUnix
            self.maxVoiceAddEdits = maxVoiceAddEdits
            self.currency = currency
            self.billingPeriod = billingPeriod
            self.characterRefreshPeriod = characterRefreshPeriod
        }
    }
}

extension ElevenLabs.SubscriptionResponseModel.MaxCreditLimitExtension {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SubscriptionResponseModel.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usd": .usd
            case "eur": .eur
            case "inr": .inr
            case "pln": .pln
            case "gbp": .gbp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "usd"
        case .eur: "eur"
        case .inr: "inr"
        case .pln: "pln"
        case .gbp: "gbp"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SubscriptionResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trialing": .trialing
            case "active": .active
            case "incomplete": .incomplete
            case "past_due": .pastDue
            case "free": .free
            case "free_disabled": .freeDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trialing: "trialing"
        case .active: "active"
        case .incomplete: "incomplete"
        case .pastDue: "past_due"
        case .free: "free"
        case .freeDisabled: "free_disabled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SubscriptionResponseModel.BillingPeriod {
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

extension ElevenLabs.SubscriptionResponseModel.CharacterRefreshPeriod {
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

extension ElevenLabs.SubscriptionResponseModel {
    public enum MaxCreditLimitExtension: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}

extension ElevenLabs.SubscriptionResponseModel {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case eur
        case inr
        case pln
        case gbp
        case other(String)
    }
}

extension ElevenLabs.SubscriptionResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trialing
        case active
        case incomplete
        case pastDue
        case free
        case freeDisabled
        case other(String)
    }
}

extension ElevenLabs.SubscriptionResponseModel {
    public enum BillingPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case _3MonthPeriod
        case _6MonthPeriod
        case annualPeriod
        case other(String)
    }
}

extension ElevenLabs.SubscriptionResponseModel {
    public enum CharacterRefreshPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthlyPeriod
        case _3MonthPeriod
        case _6MonthPeriod
        case annualPeriod
        case other(String)
    }
}
