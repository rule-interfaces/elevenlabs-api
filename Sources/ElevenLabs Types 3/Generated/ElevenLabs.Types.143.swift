public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateArrayOutput: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: ElevenLabs.TemplateArrayOutput.Status
        public let type: ElevenLabs.TemplateArrayOutput.TypeValue
        public var hasMore: Bool
        public var failureReason: ElevenLabs.TemplateArrayOutput.FailureReason?
        public var errorMessage: String?
        public var content: [ElevenLabs.TemplateOutput]?
        public var nextCursor: String?

        public init(
            id: String,
            status: ElevenLabs.TemplateArrayOutput.Status,
            hasMore: Bool,
            failureReason: ElevenLabs.TemplateArrayOutput.FailureReason? = nil,
            errorMessage: String? = nil,
            content: [ElevenLabs.TemplateOutput]? = nil,
            nextCursor: String? = nil
        ) {
            self.id = id
            self.status = status
            self.hasMore = hasMore
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.content = content
            self.nextCursor = nextCursor
            self.type = .array
        }

        private init(
            id: String,
            status: ElevenLabs.TemplateArrayOutput.Status,
            type: ElevenLabs.TemplateArrayOutput.TypeValue,
            hasMore: Bool,
            failureReason: ElevenLabs.TemplateArrayOutput.FailureReason?,
            errorMessage: String?,
            content: [ElevenLabs.TemplateOutput]?,
            nextCursor: String?
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.hasMore = hasMore
            self.failureReason = failureReason
            self.errorMessage = errorMessage
            self.content = content
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs.TemplateArrayOutput.Status {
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

extension ElevenLabs.TemplateArrayOutput.FailureReason {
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

extension ElevenLabs.TemplateArrayOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TemplateArrayOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case generating
        case completed
        case failed
        case other(String)
    }
}

extension ElevenLabs.TemplateArrayOutput {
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

extension ElevenLabs.TemplateArrayOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}
