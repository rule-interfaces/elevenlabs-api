public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfSubagent: Hashable, Sendable, JSON.Coded {
        public var executionMode: ElevenLabs.SelfSubagent.ExecutionMode?
        public var timeoutSecs: Int64?
        public var description: String?

        public init(executionMode: ElevenLabs.SelfSubagent.ExecutionMode? = nil, timeoutSecs: Int64? = nil, description: String? = nil) {
            self.executionMode = executionMode
            self.timeoutSecs = timeoutSecs
            self.description = description
        }
    }
}

extension ElevenLabs.SelfSubagent.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediate": .immediate
            case "async": .async
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "immediate"
        case .async: "async"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SelfSubagent {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case async
        case other(String)
    }
}
