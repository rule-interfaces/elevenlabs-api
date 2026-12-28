import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WebhookToolConfigOutput.TypeValue.webhook)
        public let type: ElevenLabs.WebhookToolConfigOutput.TypeValue
        public var name: String
        public var description: String
        public var apiSchema: ElevenLabs.WebhookToolApiSchemaConfigOutput
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.WebhookToolConfigOutput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.WebhookToolConfigOutput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.WebhookToolConfigOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.WebhookToolConfigOutput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.WebhookToolConfigOutput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfig?
        public var executionMode: ElevenLabs.WebhookToolConfigOutput.ExecutionMode?
        public var followRedirects: Bool?
        public var followRedirectsAllowedDomains: [String]?

        @inline(never)
        public init(
            name: String,
            description: String,
            apiSchema: ElevenLabs.WebhookToolApiSchemaConfigOutput,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.WebhookToolConfigOutput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.WebhookToolConfigOutput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.WebhookToolConfigOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.WebhookToolConfigOutput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.WebhookToolConfigOutput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig? = nil,
            executionMode: ElevenLabs.WebhookToolConfigOutput.ExecutionMode? = nil,
            followRedirects: Bool? = nil,
            followRedirectsAllowedDomains: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.apiSchema = apiSchema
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
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
            self.followRedirects = followRedirects
            self.followRedirectsAllowedDomains = followRedirectsAllowedDomains
            self.type = .webhook
        }

        private init(
            type: ElevenLabs.WebhookToolConfigOutput.TypeValue,
            name: String,
            description: String,
            apiSchema: ElevenLabs.WebhookToolApiSchemaConfigOutput,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.WebhookToolConfigOutput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.WebhookToolConfigOutput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.WebhookToolConfigOutput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.WebhookToolConfigOutput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.WebhookToolConfigOutput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig?,
            executionMode: ElevenLabs.WebhookToolConfigOutput.ExecutionMode?,
            followRedirects: Bool?,
            followRedirectsAllowedDomains: [String]?
        ) {
            self.type = type
            self.name = name
            self.description = description
            self.apiSchema = apiSchema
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
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
            self.followRedirects = followRedirects
            self.followRedirectsAllowedDomains = followRedirectsAllowedDomains
        }
    }
}

extension ElevenLabs.WebhookToolConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WebhookToolConfigOutput.InterruptionMode {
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

extension ElevenLabs.WebhookToolConfigOutput.PreToolSpeech {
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

extension ElevenLabs.WebhookToolConfigOutput.ToolCallSound {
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

extension ElevenLabs.WebhookToolConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.WebhookToolConfigOutput.ToolErrorHandlingMode {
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

extension ElevenLabs.WebhookToolConfigOutput.ExecutionMode {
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

extension ElevenLabs.WebhookToolConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
