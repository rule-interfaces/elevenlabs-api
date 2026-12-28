public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateIntegerOutput: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: ElevenLabs.TemplateIntegerOutput.Status
        public let type: ElevenLabs.TemplateIntegerOutput.TypeValue
        public var failureReason: ElevenLabs.TemplateIntegerOutput.FailureReason?
        public var errorMessage: String?
        public var content: Int64?

        public init(
            id: String,
            status: ElevenLabs.TemplateIntegerOutput.Status,
            failureReason: ElevenLabs.TemplateIntegerOutput.FailureReason? = nil,
            errorMessage: String? = nil,
            content: Int64? = nil
        ) {
            self.id = id
            self.status = status
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.content = content
            self.type = .integer
        }

        private init(
            id: String,
            status: ElevenLabs.TemplateIntegerOutput.Status,
            type: ElevenLabs.TemplateIntegerOutput.TypeValue,
            failureReason: ElevenLabs.TemplateIntegerOutput.FailureReason?,
            errorMessage: String?,
            content: Int64?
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

extension ElevenLabs.TemplateIntegerOutput.Status {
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

extension ElevenLabs.TemplateIntegerOutput.FailureReason {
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

extension ElevenLabs.TemplateIntegerOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TemplateIntegerOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case generating
        case completed
        case failed
        case other(String)
    }
}

extension ElevenLabs.TemplateIntegerOutput {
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

extension ElevenLabs.TemplateIntegerOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}
