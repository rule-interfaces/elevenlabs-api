public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.McpServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToolConfigs: ToolConfigs.Interface, Sendable {
        public protocol Interface {
            func create(
                mcpServerId: String,
                _ query: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.CreateQuery,
                _ request: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func get(mcpServerId: String, toolName: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPToolConfigOverrideOutput
            func update(
                mcpServerId: String,
                toolName: String,
                _ query: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.UpdateQuery,
                _ request: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func delete(mcpServerId: String, toolName: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-configs"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-configs"
        \.toolName
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-configs"
        \.toolName
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.UpdateQuery.self)
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tool-configs"
        \.toolName
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.PreToolSpeech?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InterruptionMode?
        public var toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSoundBehavior?
        public var executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ExecutionMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var responseTimeoutSecs: Int64?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InputOverrides]?
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigInput]?

        public init(
            toolName: String,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.PreToolSpeech? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InterruptionMode? = nil,
            toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSoundBehavior? = nil,
            executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ExecutionMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            responseTimeoutSecs: Int64? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InputOverrides]? = nil,
            responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.PreToolSpeech?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InterruptionMode?
        public var toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSoundBehavior?
        public var executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ExecutionMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var responseTimeoutSecs: Int64?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InputOverrides]?
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigInput]?

        public init(
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.PreToolSpeech? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InterruptionMode? = nil,
            toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSoundBehavior? = nil,
            executionMode: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ExecutionMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            responseTimeoutSecs: Int64? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            inputOverrides: [String: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InputOverrides]? = nil,
            responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
        ) {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.PreToolSpeech {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InterruptionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound.Choice {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("typing"), .string("elevator1"), .string("elevator2"), .string("elevator3"), .string("elevator4")].contains(json) {
                    return .choice(try ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("off")].contains(json) { return .off(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound.Choice.coder.json(value)
                case .off(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSoundBehavior {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ExecutionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.InputOverrides {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded {
        indirect case choice(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create.ToolCallSound.Choice)
        indirect case off(String)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Create {
    public enum InputOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.PreToolSpeech {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InterruptionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound.Choice {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("typing"), .string("elevator1"), .string("elevator2"), .string("elevator3"), .string("elevator4")].contains(json) {
                    return .choice(try ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("off")].contains(json) { return .off(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound.Choice.coder.json(value)
                case .off(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSoundBehavior {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ExecutionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.InputOverrides {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded {
        indirect case choice(ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update.ToolCallSound.Choice)
        indirect case off(String)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs.Request.Update {
    public enum InputOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}
