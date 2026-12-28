import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolExecution: Hashable, Sendable, JSON.Coded {
        @Named("taskSupport")
        public var taskSupport: ElevenLabs.ToolExecution.TaskSupport?

        public init(taskSupport: ElevenLabs.ToolExecution.TaskSupport? = nil) {
            self.taskSupport = taskSupport
        }
    }
}

extension ElevenLabs.ToolExecution.TaskSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "forbidden": .forbidden
            case "optional": .optional
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .forbidden: "forbidden"
        case .optional: "optional"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ToolExecution {
    public enum TaskSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case forbidden
        case optional
        case required
        case other(String)
    }
}
