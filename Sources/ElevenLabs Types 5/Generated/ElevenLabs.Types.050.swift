public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolConfigOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.MCPToolConfigOverrideOutput.PreToolSpeech?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.MCPToolConfigOverrideOutput.InterruptionMode?
        public var toolCallSound: ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSoundBehavior?
        public var executionMode: ElevenLabs.MCPToolConfigOverrideOutput.ExecutionMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var responseTimeoutSecs: Int64?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var inputOverrides: [String: ElevenLabs.MCPToolConfigOverrideOutput.InputOverrides]?
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigOutput]?

        public init(
            toolName: String,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.MCPToolConfigOverrideOutput.PreToolSpeech? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.MCPToolConfigOverrideOutput.InterruptionMode? = nil,
            toolCallSound: ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSoundBehavior? = nil,
            executionMode: ElevenLabs.MCPToolConfigOverrideOutput.ExecutionMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            responseTimeoutSecs: Int64? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            inputOverrides: [String: ElevenLabs.MCPToolConfigOverrideOutput.InputOverrides]? = nil,
            responseMocks: [ElevenLabs.ToolResponseMockConfigOutput]? = nil
        ) {
            self.toolName = toolName
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.executionMode = executionMode
            self.largeResultHandling = largeResultHandling
            self.responseTimeoutSecs = responseTimeoutSecs
            self.assignments = assignments
            self.inputOverrides = inputOverrides
            self.responseMocks = responseMocks
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.PreToolSpeech {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "force": .force
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .force: "force"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.InterruptionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "disable_during_tool": .disableDuringTool
            case "disable_during_tool_and_turn": .disableDuringToolAndTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .disableDuringTool: "disable_during_tool"
        case .disableDuringToolAndTurn: "disable_during_tool_and_turn"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "typing": .typing
            case "elevator1": .elevator1
            case "elevator2": .elevator2
            case "elevator3": .elevator3
            case "elevator4": .elevator4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typing: "typing"
        case .elevator1: "elevator1"
        case .elevator2: "elevator2"
        case .elevator3: "elevator3"
        case .elevator4: "elevator4"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("typing"), .string("elevator1"), .string("elevator2"), .string("elevator3"), .string("elevator4")].contains(json) {
                    return .choice(try ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("off")].contains(json) { return .off(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound.Choice.coder.json(value)
                case .off(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSoundBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.ExecutionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediate": .immediate
            case "post_tool_speech": .postToolSpeech
            case "async": .async
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "immediate"
        case .postToolSpeech: "post_tool_speech"
        case .async: "async"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput.InputOverrides {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("dynamic_variable") { return .dynamicVariableSchemaOverride(try ElevenLabs.DynamicVariableSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("constant") { return .constantSchemaOverride(try ElevenLabs.ConstantSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("llm") { return .llmSchemaOverride(try ElevenLabs.LLMSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("omit") { return .omitSchemaOverride(try ElevenLabs.OmitSchemaOverride.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .constantSchemaOverride(let value): try ElevenLabs.ConstantSchemaOverride.coder.json(value)
                case .dynamicVariableSchemaOverride(let value): try ElevenLabs.DynamicVariableSchemaOverride.coder.json(value)
                case .llmSchemaOverride(let value): try ElevenLabs.LLMSchemaOverride.coder.json(value)
                case .omitSchemaOverride(let value): try ElevenLabs.OmitSchemaOverride.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded {
        indirect case choice(ElevenLabs.MCPToolConfigOverrideOutput.ToolCallSound.Choice)
        indirect case off(String)
        case other(JSON)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOverrideOutput {
    public enum InputOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}
