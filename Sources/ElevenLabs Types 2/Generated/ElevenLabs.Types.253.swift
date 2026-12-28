public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateNumberOutput: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: ElevenLabs.TemplateNumberOutput.Status
        public let type: ElevenLabs.TemplateNumberOutput.TypeValue
        public var failureReason: ElevenLabs.TemplateNumberOutput.FailureReason?
        public var errorMessage: String?
        public var content: Double?

        public init(
            id: String,
            status: ElevenLabs.TemplateNumberOutput.Status,
            failureReason: ElevenLabs.TemplateNumberOutput.FailureReason? = nil,
            errorMessage: String? = nil,
            content: Double? = nil
        ) {
            self.id = id
            self.status = status
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.content = content
            self.type = .number
        }

        private init(
            id: String,
            status: ElevenLabs.TemplateNumberOutput.Status,
            type: ElevenLabs.TemplateNumberOutput.TypeValue,
            failureReason: ElevenLabs.TemplateNumberOutput.FailureReason?,
            errorMessage: String?,
            content: Double?
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.content = content
        }
    }
}

extension ElevenLabs.TemplateNumberOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "generating": .generating
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .generating: "generating"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TemplateNumberOutput.FailureReason {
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

extension ElevenLabs.TemplateNumberOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TemplateNumberOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case generating
        case completed
        case failed
        case other(String)
    }
}

extension ElevenLabs.TemplateNumberOutput {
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

extension ElevenLabs.TemplateNumberOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}
