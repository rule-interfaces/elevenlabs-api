public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailOutput: Hashable, Sendable, JSON.Coded {
        public var executionMode: ElevenLabs.ModerationGuardrailOutput.ExecutionMode?
        public var config: ElevenLabs.ModerationConfig?

        public init(executionMode: ElevenLabs.ModerationGuardrailOutput.ExecutionMode? = nil, config: ElevenLabs.ModerationConfig? = nil) {
            self.executionMode = executionMode
            self.config = config
        }
    }
}

extension ElevenLabs.ModerationGuardrailOutput.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "streaming": .streaming
            case "blocking": .blocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .streaming: "streaming"
        case .blocking: "blocking"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ModerationGuardrailOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streaming
        case blocking
        case other(String)
    }
}
