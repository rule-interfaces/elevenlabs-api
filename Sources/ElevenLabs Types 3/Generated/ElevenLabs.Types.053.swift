public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeadDetailResponse: Hashable, Sendable, JSON.Coded {
        public var leadId: String
        public var phoneNumber: String
        public var phoneNumbersIndex: Int64
        public var userId: String
        public var attemptCount: Int64
        public var failureCount: Int64
        public var callbackCount: Int64
        public var redirectCount: Int64
        public var doNotCall: Bool
        public var updatedAtUnix: Int64
        public var dynamicVariables: JSON
        public var overrides: ElevenLabs.FlattenedConfigOverrides
        public var recipientId: String?
        public var phoneNumbers: [String]?
        public var timezoneOverride: String?
        public var terminalDisposition: ElevenLabs.LeadDetailResponse.TerminalDisposition?
        public var createdAtUnix: Int64?
        public var delivery: ElevenLabs.LeadDeliveryView?

        public init(
            leadId: String,
            phoneNumber: String,
            phoneNumbersIndex: Int64,
            userId: String,
            attemptCount: Int64,
            failureCount: Int64,
            callbackCount: Int64,
            redirectCount: Int64,
            doNotCall: Bool,
            updatedAtUnix: Int64,
            dynamicVariables: JSON,
            overrides: ElevenLabs.FlattenedConfigOverrides,
            recipientId: String? = nil,
            phoneNumbers: [String]? = nil,
            timezoneOverride: String? = nil,
            terminalDisposition: ElevenLabs.LeadDetailResponse.TerminalDisposition? = nil,
            createdAtUnix: Int64? = nil,
            delivery: ElevenLabs.LeadDeliveryView? = nil
        ) {
            self.leadId = leadId
            self.phoneNumber = phoneNumber
            self.phoneNumbersIndex = phoneNumbersIndex
            self.userId = userId
            self.attemptCount = attemptCount
            self.failureCount = failureCount
            self.callbackCount = callbackCount
            self.redirectCount = redirectCount
            self.doNotCall = doNotCall
            self.updatedAtUnix = updatedAtUnix
            self.dynamicVariables = dynamicVariables
            self.overrides = overrides
            self.recipientId = recipientId
            self.phoneNumbers = phoneNumbers
            self.timezoneOverride = timezoneOverride
            self.terminalDisposition = terminalDisposition
            self.createdAtUnix = createdAtUnix
            self.delivery = delivery
        }
    }
}

extension ElevenLabs.LeadDetailResponse.TerminalDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "campaign_ended": .campaignEnded
            case "removed": .removed
            case "do_not_call": .doNotCall
            case "completed": .completed
            case "cancelled": .cancelled
            case "suppressed": .suppressed
            case "attempt_ceiling_reached": .attemptCeilingReached
            case "callback_ceiling_reached": .callbackCeilingReached
            case "redirect_ceiling_reached": .redirectCeilingReached
            case "permission_not_granted": .permissionNotGranted
            case "permission_declined": .permissionDeclined
            case "permission_request_blocked": .permissionRequestBlocked
            case "permission_expired": .permissionExpired
            case "callback_time_invalid": .callbackTimeInvalid
            case "redirect_number_invalid": .redirectNumberInvalid
            case "couldnt_process": .couldntProcess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .campaignEnded: "campaign_ended"
        case .removed: "removed"
        case .doNotCall: "do_not_call"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .suppressed: "suppressed"
        case .attemptCeilingReached: "attempt_ceiling_reached"
        case .callbackCeilingReached: "callback_ceiling_reached"
        case .redirectCeilingReached: "redirect_ceiling_reached"
        case .permissionNotGranted: "permission_not_granted"
        case .permissionDeclined: "permission_declined"
        case .permissionRequestBlocked: "permission_request_blocked"
        case .permissionExpired: "permission_expired"
        case .callbackTimeInvalid: "callback_time_invalid"
        case .redirectNumberInvalid: "redirect_number_invalid"
        case .couldntProcess: "couldnt_process"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.LeadDetailResponse {
    public enum TerminalDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case campaignEnded
        case removed
        case doNotCall
        case completed
        case cancelled
        case suppressed
        case attemptCeilingReached
        case callbackCeilingReached
        case redirectCeilingReached
        case permissionNotGranted
        case permissionDeclined
        case permissionRequestBlocked
        case permissionExpired
        case callbackTimeInvalid
        case redirectNumberInvalid
        case couldntProcess
        case other(String)
    }
}
