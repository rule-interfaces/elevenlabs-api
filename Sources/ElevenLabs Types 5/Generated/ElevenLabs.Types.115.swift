import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ClientToolConfigOutput.TypeValue.client)
        public let type: ElevenLabs.ClientToolConfigOutput.TypeValue
        public var name: String
        public var description: String
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.ClientToolConfigOutput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.ClientToolConfigOutput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.ClientToolConfigOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.ClientToolConfigOutput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.ClientToolConfigOutput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput?
        public var expectsResponse: Bool?
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfig?
        public var executionMode: ElevenLabs.ClientToolConfigOutput.ExecutionMode?

        public init(
            name: String,
            description: String,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.ClientToolConfigOutput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.ClientToolConfigOutput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.ClientToolConfigOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.ClientToolConfigOutput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.ClientToolConfigOutput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput? = nil,
            expectsResponse: Bool? = nil,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig? = nil,
            executionMode: ElevenLabs.ClientToolConfigOutput.ExecutionMode? = nil
        ) {
            self.name = name
            self.description = description
            self.responseTimeoutSecs = responseTimeoutSecs
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.assignments = assignments
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.largeResultHandling = largeResultHandling
            self.parameters = parameters
            self.expectsResponse = expectsResponse
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
            self.type = .client
        }

        private init(
            type: ElevenLabs.ClientToolConfigOutput.TypeValue,
            name: String,
            description: String,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.ClientToolConfigOutput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.ClientToolConfigOutput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.ClientToolConfigOutput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.ClientToolConfigOutput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.ClientToolConfigOutput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput?,
            expectsResponse: Bool?,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig?,
            executionMode: ElevenLabs.ClientToolConfigOutput.ExecutionMode?
        ) {
            self.type = type
            self.name = name
            self.description = description
            self.responseTimeoutSecs = responseTimeoutSecs
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.assignments = assignments
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.largeResultHandling = largeResultHandling
            self.parameters = parameters
            self.expectsResponse = expectsResponse
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
        }
    }
}

extension ElevenLabs.ClientToolConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ClientToolConfigOutput.InterruptionMode {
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

extension ElevenLabs.ClientToolConfigOutput.PreToolSpeech {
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

extension ElevenLabs.ClientToolConfigOutput.ToolCallSound {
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

extension ElevenLabs.ClientToolConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.ClientToolConfigOutput.ToolErrorHandlingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "summarized": .summarized
            case "passthrough": .passthrough
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .summarized: "summarized"
        case .passthrough: "passthrough"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ClientToolConfigOutput.ExecutionMode {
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

extension ElevenLabs.ClientToolConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.ClientToolConfigOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
