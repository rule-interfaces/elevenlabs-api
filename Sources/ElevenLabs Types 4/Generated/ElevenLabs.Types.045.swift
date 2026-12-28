public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningResponseModel: Hashable, Sendable, JSON.Coded {
        public var isAllowedToFineTune: Bool?
        public var state: [String: ElevenLabs.FineTuningResponseModel.State]?
        public var verificationFailures: [String]?
        public var verificationAttemptsCount: Int64?
        public var manualVerificationRequested: Bool?
        public var language: String?
        public var progress: [String: Double]?
        public var message: [String: String]?
        public var datasetDurationSeconds: Double?
        public var verificationAttempts: [ElevenLabs.VerificationAttemptResponseModel]?
        public var sliceIds: [String]?
        public var manualVerification: ElevenLabs.ManualVerificationResponseModel?
        public var maxVerificationAttempts: Int64?
        public var nextMaxVerificationAttemptsResetUnixMs: Int64?
        public var finetuningState: JSON?

        public init(
            isAllowedToFineTune: Bool? = nil,
            state: [String: ElevenLabs.FineTuningResponseModel.State]? = nil,
            verificationFailures: [String]? = nil,
            verificationAttemptsCount: Int64? = nil,
            manualVerificationRequested: Bool? = nil,
            language: String? = nil,
            progress: [String: Double]? = nil,
            message: [String: String]? = nil,
            datasetDurationSeconds: Double? = nil,
            verificationAttempts: [ElevenLabs.VerificationAttemptResponseModel]? = nil,
            sliceIds: [String]? = nil,
            manualVerification: ElevenLabs.ManualVerificationResponseModel? = nil,
            maxVerificationAttempts: Int64? = nil,
            nextMaxVerificationAttemptsResetUnixMs: Int64? = nil,
            finetuningState: JSON? = nil
        ) {
            self.isAllowedToFineTune = isAllowedToFineTune
            self.state = state
            self.verificationFailures = verificationFailures
            self.verificationAttemptsCount = verificationAttemptsCount
            self.manualVerificationRequested = manualVerificationRequested
            self.language = language
            self.progress = progress
            self.message = message
            self.datasetDurationSeconds = datasetDurationSeconds
            self.verificationAttempts = verificationAttempts
            self.sliceIds = sliceIds
            self.manualVerification = manualVerification
            self.maxVerificationAttempts = maxVerificationAttempts
            self.nextMaxVerificationAttemptsResetUnixMs = nextMaxVerificationAttemptsResetUnixMs
            self.finetuningState = finetuningState
        }
    }
}

extension ElevenLabs.FineTuningResponseModel.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_started": .notStarted
            case "queued": .queued
            case "fine_tuning": .fineTuning
            case "fine_tuned": .fineTuned
            case "failed": .failed
            case "delayed": .delayed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "not_started"
        case .queued: "queued"
        case .fineTuning: "fine_tuning"
        case .fineTuned: "fine_tuned"
        case .failed: "failed"
        case .delayed: "delayed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.FineTuningResponseModel {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case queued
        case fineTuning
        case fineTuned
        case failed
        case delayed
        case other(String)
    }
}
