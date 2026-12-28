import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.MCPToolConfigOutput.TypeValue.mcp)
        public let type: ElevenLabs.MCPToolConfigOutput.TypeValue
        public var name: String
        public var description: String
        public var integrationType: ElevenLabs.MCPToolConfigOutput.IntegrationType
        public var mcpToolName: String
        public var mcpToolDescription: String
        public var mcpServerId: String
        public var mcpServerName: String
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.MCPToolConfigOutput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.MCPToolConfigOutput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.MCPToolConfigOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.MCPToolConfigOutput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.MCPToolConfigOutput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput?
        public var approvalPolicy: ElevenLabs.MCPToolConfigOutput.ApprovalPolicy?
        public var mcpInputSchema: JSON?
        public var executionMode: ElevenLabs.MCPToolConfigOutput.ExecutionMode?
        public var inputOverrides: [String: ElevenLabs.MCPToolConfigOutput.InputOverrides]?

        public init(
            name: String,
            description: String,
            integrationType: ElevenLabs.MCPToolConfigOutput.IntegrationType,
            mcpToolName: String,
            mcpToolDescription: String,
            mcpServerId: String,
            mcpServerName: String,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.MCPToolConfigOutput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.MCPToolConfigOutput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.MCPToolConfigOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.MCPToolConfigOutput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.MCPToolConfigOutput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput? = nil,
            approvalPolicy: ElevenLabs.MCPToolConfigOutput.ApprovalPolicy? = nil,
            mcpInputSchema: JSON? = nil,
            executionMode: ElevenLabs.MCPToolConfigOutput.ExecutionMode? = nil,
            inputOverrides: [String: ElevenLabs.MCPToolConfigOutput.InputOverrides]? = nil
        ) {
            self.name = name
            self.description = description
            self.integrationType = integrationType
            self.mcpToolName = mcpToolName
            self.mcpToolDescription = mcpToolDescription
            self.mcpServerId = mcpServerId
            self.mcpServerName = mcpServerName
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
            self.approvalPolicy = approvalPolicy
            self.mcpInputSchema = mcpInputSchema
            self.executionMode = executionMode
            self.inputOverrides = inputOverrides
            self.type = .mcp
        }

        private init(
            type: ElevenLabs.MCPToolConfigOutput.TypeValue,
            name: String,
            description: String,
            integrationType: ElevenLabs.MCPToolConfigOutput.IntegrationType,
            mcpToolName: String,
            mcpToolDescription: String,
            mcpServerId: String,
            mcpServerName: String,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.MCPToolConfigOutput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.MCPToolConfigOutput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.MCPToolConfigOutput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.MCPToolConfigOutput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.MCPToolConfigOutput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            parameters: ElevenLabs.ObjectJsonSchemaPropertyOutput?,
            approvalPolicy: ElevenLabs.MCPToolConfigOutput.ApprovalPolicy?,
            mcpInputSchema: JSON?,
            executionMode: ElevenLabs.MCPToolConfigOutput.ExecutionMode?,
            inputOverrides: [String: ElevenLabs.MCPToolConfigOutput.InputOverrides]?
        ) {
            self.type = type
            self.name = name
            self.description = description
            self.integrationType = integrationType
            self.mcpToolName = mcpToolName
            self.mcpToolDescription = mcpToolDescription
            self.mcpServerId = mcpServerId
            self.mcpServerName = mcpServerName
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
            self.approvalPolicy = approvalPolicy
            self.mcpInputSchema = mcpInputSchema
            self.executionMode = executionMode
            self.inputOverrides = inputOverrides
        }
    }
}

extension ElevenLabs.MCPToolConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.MCPToolConfigOutput.InterruptionMode {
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

extension ElevenLabs.MCPToolConfigOutput.PreToolSpeech {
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

extension ElevenLabs.MCPToolConfigOutput.ToolCallSound {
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

extension ElevenLabs.MCPToolConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.MCPToolConfigOutput.ToolErrorHandlingMode {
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

extension ElevenLabs.MCPToolConfigOutput.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mcp_server": .mcpServer
            case "mcp_integration": .mcpIntegration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mcpServer: "mcp_server"
        case .mcpIntegration: "mcp_integration"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOutput.ApprovalPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_approve_all": .autoApproveAll
            case "require_approval_all": .requireApprovalAll
            case "require_approval_per_tool": .requireApprovalPerTool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoApproveAll: "auto_approve_all"
        case .requireApprovalAll: "require_approval_all"
        case .requireApprovalPerTool: "require_approval_per_tool"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPToolConfigOutput.ExecutionMode {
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

extension ElevenLabs.MCPToolConfigOutput.InputOverrides {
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

extension ElevenLabs.MCPToolConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcpServer
        case mcpIntegration
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproveAll
        case requireApprovalAll
        case requireApprovalPerTool
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}

extension ElevenLabs.MCPToolConfigOutput {
    public enum InputOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}
