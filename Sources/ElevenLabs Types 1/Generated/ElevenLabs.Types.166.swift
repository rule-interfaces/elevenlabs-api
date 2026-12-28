public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaGenerationFailedResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let status: ElevenLabs.MediaGenerationFailedResponse.Status
        public var failureReason: ElevenLabs.MediaGenerationFailedResponse.FailureReason
        public var errorMessage: String

        public init(id: String, failureReason: ElevenLabs.MediaGenerationFailedResponse.FailureReason, errorMessage: String) {
            self.id = id
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.status = .failed
        }

        private init(id: String, status: ElevenLabs.MediaGenerationFailedResponse.Status, failureReason: ElevenLabs.MediaGenerationFailedResponse.FailureReason, errorMessage: String) {
            self.id = id
            self.status = status
            self.failureReason = failureReason
            self.errorMessage = errorMessage
        }
    }
}

extension ElevenLabs.MediaGenerationFailedResponse.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.MediaGenerationFailedResponse.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeout": .timeout
            case "model_error": .modelError
            case "moderated": .moderated
            case "invalid_parameters": .invalidParameters
            case "dependency_failed": .dependencyFailed
            case "charging_failed": .chargingFailed
            case "internal_error": .internalError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeout: "timeout"
        case .modelError: "model_error"
        case .moderated: "moderated"
        case .invalidParameters: "invalid_parameters"
        case .dependencyFailed: "dependency_failed"
        case .chargingFailed: "charging_failed"
        case .internalError: "internal_error"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MediaGenerationFailedResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension ElevenLabs.MediaGenerationFailedResponse {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeout
        case modelError
        case moderated
        case invalidParameters
        case dependencyFailed
        case chargingFailed
        case internalError
        case other(String)
    }
}
