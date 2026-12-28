public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallView: Hashable, Sendable, JSON.Coded {
        public var intentId: String
        public var leadId: String
        public var intentType: ElevenLabs.CallView.IntentType
        public var status: ElevenLabs.CallView.Status
        public var phoneNumber: String
        public var scheduledTimeUnix: Int64
        public var coldAttempt: Int64?
        public var conversationId: String?
        public var outcome: ElevenLabs.CallView.Outcome?
        public var callResult: ElevenLabs.CallView.CallResult?
        public var outcomeAtUnix: Int64?
        public var decisionDisposition: ElevenLabs.CallView.DecisionDisposition?
        public var collectedDynamicVariables: JSON?
        public var delivery: ElevenLabs.LeadDeliveryView?

        public init(
            intentId: String,
            leadId: String,
            intentType: ElevenLabs.CallView.IntentType,
            status: ElevenLabs.CallView.Status,
            phoneNumber: String,
            scheduledTimeUnix: Int64,
            coldAttempt: Int64? = nil,
            conversationId: String? = nil,
            outcome: ElevenLabs.CallView.Outcome? = nil,
            callResult: ElevenLabs.CallView.CallResult? = nil,
            outcomeAtUnix: Int64? = nil,
            decisionDisposition: ElevenLabs.CallView.DecisionDisposition? = nil,
            collectedDynamicVariables: JSON? = nil,
            delivery: ElevenLabs.LeadDeliveryView? = nil
        ) {
            self.intentId = intentId
            self.leadId = leadId
            self.intentType = intentType
            self.status = status
            self.phoneNumber = phoneNumber
            self.scheduledTimeUnix = scheduledTimeUnix
            self.coldAttempt = coldAttempt
            self.conversationId = conversationId
            self.outcome = outcome
            self.callResult = callResult
            self.outcomeAtUnix = outcomeAtUnix
            self.decisionDisposition = decisionDisposition
            self.collectedDynamicVariables = collectedDynamicVariables
            self.delivery = delivery
        }
    }
}

extension ElevenLabs.CallView.IntentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initial": .initial
            case "retry": .retry
            case "callback": .callback
            case "redirect": .redirect
            case "inbound": .inbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initial: "initial"
        case .retry: "retry"
        case .callback: "callback"
        case .redirect: "redirect"
        case .inbound: "inbound"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CallView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "submitted": .submitted
            case "completed": .completed
            case "cancelled": .cancelled
            case "attention": .attention
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .submitted: "submitted"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .attention: "attention"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CallView.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "dispatched": .dispatched
            case "initiated": .initiated
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            case "voicemail": .voicemail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .dispatched: "dispatched"
        case .initiated: "initiated"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .voicemail: "voicemail"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CallView.CallResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "answered": .answered
            case "voicemail": .voicemail
            case "busy": .busy
            case "no_answer": .noAnswer
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .answered: "answered"
        case .voicemail: "voicemail"
        case .busy: "busy"
        case .noAnswer: "no_answer"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CallView.DecisionDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "retry_queued": .retryQueued
            case "callback_queued": .callbackQueued
            case "redirect_queued": .redirectQueued
            case "attention": .attention
            case "cancelled": .cancelled
            case "do_not_call": .doNotCall
            case "suppressed": .suppressed
            case "window_suspended": .windowSuspended
            case "attempt_ceiling_reached": .attemptCeilingReached
            case "callback_ceiling_reached": .callbackCeilingReached
            case "redirect_ceiling_reached": .redirectCeilingReached
            case "callback_time_invalid": .callbackTimeInvalid
            case "redirect_number_invalid": .redirectNumberInvalid
            case "couldnt_process": .couldntProcess
            case "suppressed_do_not_call": .suppressedDoNotCall
            case "suppressed_after_stop": .suppressedAfterStop
            case "permission_not_granted": .permissionNotGranted
            case "permission_declined": .permissionDeclined
            case "permission_request_blocked": .permissionRequestBlocked
            case "permission_expired": .permissionExpired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .retryQueued: "retry_queued"
        case .callbackQueued: "callback_queued"
        case .redirectQueued: "redirect_queued"
        case .attention: "attention"
        case .cancelled: "cancelled"
        case .doNotCall: "do_not_call"
        case .suppressed: "suppressed"
        case .windowSuspended: "window_suspended"
        case .attemptCeilingReached: "attempt_ceiling_reached"
        case .callbackCeilingReached: "callback_ceiling_reached"
        case .redirectCeilingReached: "redirect_ceiling_reached"
        case .callbackTimeInvalid: "callback_time_invalid"
        case .redirectNumberInvalid: "redirect_number_invalid"
        case .couldntProcess: "couldnt_process"
        case .suppressedDoNotCall: "suppressed_do_not_call"
        case .suppressedAfterStop: "suppressed_after_stop"
        case .permissionNotGranted: "permission_not_granted"
        case .permissionDeclined: "permission_declined"
        case .permissionRequestBlocked: "permission_request_blocked"
        case .permissionExpired: "permission_expired"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CallView {
    public enum IntentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case retry
        case callback
        case redirect
        case inbound
        case other(String)
    }
}

extension ElevenLabs.CallView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case submitted
        case completed
        case cancelled
        case attention
        case other(String)
    }
}

extension ElevenLabs.CallView {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case dispatched
        case initiated
        case inProgress
        case completed
        case failed
        case cancelled
        case voicemail
        case other(String)
    }
}

extension ElevenLabs.CallView {
    public enum CallResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case answered
        case voicemail
        case busy
        case noAnswer
        case failed
        case other(String)
    }
}

extension ElevenLabs.CallView {
    public enum DecisionDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case retryQueued
        case callbackQueued
        case redirectQueued
        case attention
        case cancelled
        case doNotCall
        case suppressed
        case windowSuspended
        case attemptCeilingReached
        case callbackCeilingReached
        case redirectCeilingReached
        case callbackTimeInvalid
        case redirectNumberInvalid
        case couldntProcess
        case suppressedDoNotCall
        case suppressedAfterStop
        case permissionNotGranted
        case permissionDeclined
        case permissionRequestBlocked
        case permissionExpired
        case other(String)
    }
}
