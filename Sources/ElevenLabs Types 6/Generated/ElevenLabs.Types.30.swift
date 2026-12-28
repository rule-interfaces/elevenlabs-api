public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchCallDetailedResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var agentId: String
        public var createdAtUnix: Int64
        public var scheduledTimeUnix: Int64
        public var totalCallsDispatched: Int64
        public var totalCallsScheduled: Int64
        public var totalCallsFinished: Int64
        public var lastUpdatedAtUnix: Int64
        public var status: ElevenLabs.BatchCallDetailedResponse.Status
        public var retryCount: Int64
        public var telephonyCallConfig: ElevenLabs.TelephonyCallConfigOutput
        public var agentName: String
        public var recipients: [ElevenLabs.OutboundCallRecipientResponseModel]
        public var phoneNumberId: String?
        public var phoneProvider: ElevenLabs.BatchCallDetailedResponse.PhoneProvider?
        public var whatsappParams: ElevenLabs.BatchCallWhatsAppParams?
        public var branchId: String?
        public var environment: String?
        public var timezone: String?
        public var targetConcurrencyLimit: Int64?
        public var branchName: String?

        public init(
            id: String,
            name: String,
            agentId: String,
            createdAtUnix: Int64,
            scheduledTimeUnix: Int64,
            totalCallsDispatched: Int64,
            totalCallsScheduled: Int64,
            totalCallsFinished: Int64,
            lastUpdatedAtUnix: Int64,
            status: ElevenLabs.BatchCallDetailedResponse.Status,
            retryCount: Int64,
            telephonyCallConfig: ElevenLabs.TelephonyCallConfigOutput,
            agentName: String,
            recipients: [ElevenLabs.OutboundCallRecipientResponseModel],
            phoneNumberId: String? = nil,
            phoneProvider: ElevenLabs.BatchCallDetailedResponse.PhoneProvider? = nil,
            whatsappParams: ElevenLabs.BatchCallWhatsAppParams? = nil,
            branchId: String? = nil,
            environment: String? = nil,
            timezone: String? = nil,
            targetConcurrencyLimit: Int64? = nil,
            branchName: String? = nil
        ) {
            self.id = id
            self.name = name
            self.agentId = agentId
            self.createdAtUnix = createdAtUnix
            self.scheduledTimeUnix = scheduledTimeUnix
            self.totalCallsDispatched = totalCallsDispatched
            self.totalCallsScheduled = totalCallsScheduled
            self.totalCallsFinished = totalCallsFinished
            self.lastUpdatedAtUnix = lastUpdatedAtUnix
            self.status = status
            self.retryCount = retryCount
            self.telephonyCallConfig = telephonyCallConfig
            self.agentName = agentName
            self.recipients = recipients
            self.phoneNumberId = phoneNumberId
            self.phoneProvider = phoneProvider
            self.whatsappParams = whatsappParams
            self.branchId = branchId
            self.environment = environment
            self.timezone = timezone
            self.targetConcurrencyLimit = targetConcurrencyLimit
            self.branchName = branchName
        }
    }
}

extension ElevenLabs.BatchCallDetailedResponse.PhoneProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "sip_trunk": .sipTrunk
            case "exotel": .exotel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .sipTrunk: "sip_trunk"
        case .exotel: "exotel"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BatchCallDetailedResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.BatchCallDetailedResponse {
    public enum PhoneProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case sipTrunk
        case exotel
        case other(String)
    }
}

extension ElevenLabs.BatchCallDetailedResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
