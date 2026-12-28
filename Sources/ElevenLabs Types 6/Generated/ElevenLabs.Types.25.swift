import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookToolConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WebhookToolConfigInput.TypeValue.webhook)
        public let type: ElevenLabs.WebhookToolConfigInput.TypeValue
        public var name: String
        public var description: String
        public var apiSchema: ElevenLabs.WebhookToolApiSchemaConfigInput
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.WebhookToolConfigInput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.WebhookToolConfigInput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.WebhookToolConfigInput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.WebhookToolConfigInput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.WebhookToolConfigInput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfig?
        public var executionMode: ElevenLabs.WebhookToolConfigInput.ExecutionMode?
        public var followRedirects: Bool?
        public var followRedirectsAllowedDomains: [String]?

        @inline(never)
        public init(
            name: String,
            description: String,
            apiSchema: ElevenLabs.WebhookToolApiSchemaConfigInput,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.WebhookToolConfigInput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.WebhookToolConfigInput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.WebhookToolConfigInput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.WebhookToolConfigInput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.WebhookToolConfigInput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig? = nil,
            executionMode: ElevenLabs.WebhookToolConfigInput.ExecutionMode? = nil,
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
            type: ElevenLabs.WebhookToolConfigInput.TypeValue,
            name: String,
            description: String,
            apiSchema: ElevenLabs.WebhookToolApiSchemaConfigInput,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.WebhookToolConfigInput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.WebhookToolConfigInput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.WebhookToolConfigInput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.WebhookToolConfigInput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.WebhookToolConfigInput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig?,
            executionMode: ElevenLabs.WebhookToolConfigInput.ExecutionMode?,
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

extension ElevenLabs.WebhookToolConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WebhookToolConfigInput.InterruptionMode {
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

extension ElevenLabs.WebhookToolConfigInput.PreToolSpeech {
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

extension ElevenLabs.WebhookToolConfigInput.ToolCallSound {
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

extension ElevenLabs.WebhookToolConfigInput.ToolCallSoundBehavior {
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

extension ElevenLabs.WebhookToolConfigInput.ToolErrorHandlingMode {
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

extension ElevenLabs.WebhookToolConfigInput.ExecutionMode {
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

extension ElevenLabs.WebhookToolConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.WebhookToolConfigInput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
