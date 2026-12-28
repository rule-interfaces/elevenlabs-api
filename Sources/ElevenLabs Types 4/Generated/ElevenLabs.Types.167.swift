public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentGuardrailOutput: Hashable, Sendable, JSON.Coded {
        public var executionMode: ElevenLabs.ContentGuardrailOutput.ExecutionMode?
        public var config: ElevenLabs.ContentConfig?
        public var triggerAction: ElevenLabs.ContentGuardrailOutput.TriggerAction?

        public init(
            executionMode: ElevenLabs.ContentGuardrailOutput.ExecutionMode? = nil,
            config: ElevenLabs.ContentConfig? = nil,
            triggerAction: ElevenLabs.ContentGuardrailOutput.TriggerAction? = nil
        ) {
            self.executionMode = executionMode
            self.config = config
            self.triggerAction = triggerAction
        }
    }
}

extension ElevenLabs.ContentGuardrailOutput.ExecutionMode {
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

extension ElevenLabs.ContentGuardrailOutput.TriggerAction {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("end_call") { return .endCallTriggerAction(try ElevenLabs.EndCallTriggerAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("retry") { return .retryTriggerAction(try ElevenLabs.RetryTriggerAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endCallTriggerAction(let value): try ElevenLabs.EndCallTriggerAction.coder.json(value)
                case .retryTriggerAction(let value): try ElevenLabs.RetryTriggerAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ContentGuardrailOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streaming
        case blocking
        case other(String)
    }
}

extension ElevenLabs.ContentGuardrailOutput {
    public enum TriggerAction: Hashable, Sendable, JSON.Coded {
        indirect case endCallTriggerAction(ElevenLabs.EndCallTriggerAction)
        indirect case retryTriggerAction(ElevenLabs.RetryTriggerAction)
        case other(JSON)
    }
}
