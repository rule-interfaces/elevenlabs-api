public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubAgentOutput: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var description: String
        public var executionMode: ElevenLabs.SubAgentOutput.ExecutionMode?
        public var timeoutSecs: Int64?
        public var branchId: String?
        public var parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput?

        public init(
            agentId: String,
            description: String,
            executionMode: ElevenLabs.SubAgentOutput.ExecutionMode? = nil,
            timeoutSecs: Int64? = nil,
            branchId: String? = nil,
            parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput? = nil
        ) {
            self.agentId = agentId
            self.description = description
            self.executionMode = executionMode
            self.timeoutSecs = timeoutSecs
            self.branchId = branchId
            self.parameters = parameters
        }
    }
}

extension ElevenLabs.SubAgentOutput.ExecutionMode {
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

extension ElevenLabs.SubAgentOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case async
        case other(String)
    }
}
