import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiIntegrationWebhookToolConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ApiIntegrationWebhookToolConfigInput.TypeValue.apiIntegrationWebhook)
        public let type: ElevenLabs.ApiIntegrationWebhookToolConfigInput.TypeValue
        public var name: String
        public var description: String
        public var apiIntegrationId: String
        public var apiIntegrationConnectionId: String
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigInput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfig?
        public var executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ExecutionMode?
        public var toolVersion: String?
        public var apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides?

        public init(
            name: String,
            description: String,
            apiIntegrationId: String,
            apiIntegrationConnectionId: String,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigInput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig? = nil,
            executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ExecutionMode? = nil,
            toolVersion: String? = nil,
            apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides? = nil
        ) {
            self.name = name
            self.description = description
            self.apiIntegrationId = apiIntegrationId
            self.apiIntegrationConnectionId = apiIntegrationConnectionId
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
            self.toolVersion = toolVersion
            self.apiSchemaOverrides = apiSchemaOverrides
            self.type = .apiIntegrationWebhook
        }

        private init(
            type: ElevenLabs.ApiIntegrationWebhookToolConfigInput.TypeValue,
            name: String,
            description: String,
            apiIntegrationId: String,
            apiIntegrationConnectionId: String,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigInput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig?,
            executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigInput.ExecutionMode?,
            toolVersion: String?,
            apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides?
        ) {
            self.type = type
            self.name = name
            self.description = description
            self.apiIntegrationId = apiIntegrationId
            self.apiIntegrationConnectionId = apiIntegrationConnectionId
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
            self.toolVersion = toolVersion
            self.apiSchemaOverrides = apiSchemaOverrides
        }
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.InterruptionMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.PreToolSpeech {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSound {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolCallSoundBehavior {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.ToolErrorHandlingMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput.ExecutionMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigInput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
