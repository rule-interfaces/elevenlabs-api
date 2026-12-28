public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiIntegrationWebhookToolConfigOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.TypeValue
        public var name: String
        public var description: String
        public var responseTimeoutSecs: Int64
        public var disableInterruptions: Bool
        public var interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.InterruptionMode
        public var forcePreToolSpeech: Bool
        public var preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.PreToolSpeech
        public var assignments: [ElevenLabs.DynamicVariableAssignment]
        public var toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSoundBehavior
        public var toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolErrorHandlingMode
        public var dynamicVariables: ElevenLabs.DynamicVariablesConfig
        public var executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ExecutionMode
        public var toolVersion: String
        public var apiIntegrationId: String
        public var apiIntegrationConnectionId: String
        public var toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSound?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides?

        public init(
            name: String,
            description: String,
            responseTimeoutSecs: Int64,
            disableInterruptions: Bool,
            interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.InterruptionMode,
            forcePreToolSpeech: Bool,
            preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.PreToolSpeech,
            assignments: [ElevenLabs.DynamicVariableAssignment],
            toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSoundBehavior,
            toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolErrorHandlingMode,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig,
            executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ExecutionMode,
            toolVersion: String,
            apiIntegrationId: String,
            apiIntegrationConnectionId: String,
            toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSound? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides? = nil
        ) {
            self.name = name
            self.description = description
            self.responseTimeoutSecs = responseTimeoutSecs
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.assignments = assignments
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
            self.toolVersion = toolVersion
            self.apiIntegrationId = apiIntegrationId
            self.apiIntegrationConnectionId = apiIntegrationConnectionId
            self.toolCallSound = toolCallSound
            self.largeResultHandling = largeResultHandling
            self.apiSchemaOverrides = apiSchemaOverrides
            self.type = .apiIntegrationWebhook
        }

        private init(
            type: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.TypeValue,
            name: String,
            description: String,
            responseTimeoutSecs: Int64,
            disableInterruptions: Bool,
            interruptionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.InterruptionMode,
            forcePreToolSpeech: Bool,
            preToolSpeech: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.PreToolSpeech,
            assignments: [ElevenLabs.DynamicVariableAssignment],
            toolCallSoundBehavior: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSoundBehavior,
            toolErrorHandlingMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolErrorHandlingMode,
            dynamicVariables: ElevenLabs.DynamicVariablesConfig,
            executionMode: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ExecutionMode,
            toolVersion: String,
            apiIntegrationId: String,
            apiIntegrationConnectionId: String,
            toolCallSound: ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSound?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            apiSchemaOverrides: ElevenLabs.ApiIntegrationWebhookOverrides?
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
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.dynamicVariables = dynamicVariables
            self.executionMode = executionMode
            self.toolVersion = toolVersion
            self.apiIntegrationId = apiIntegrationId
            self.apiIntegrationConnectionId = apiIntegrationConnectionId
            self.toolCallSound = toolCallSound
            self.largeResultHandling = largeResultHandling
            self.apiSchemaOverrides = apiSchemaOverrides
        }
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.InterruptionMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.PreToolSpeech {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSound {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ToolErrorHandlingMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput.ExecutionMode {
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

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookToolConfigOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
