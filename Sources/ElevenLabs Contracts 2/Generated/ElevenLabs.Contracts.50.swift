public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpServers: McpServers.Interface, Sendable {
        public protocol Interface {
            var tools: ElevenLabsContracts2.V1.Convai.McpServers.Tools { get }
            var approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.ApprovalPolicy { get }
            var toolApprovals: ElevenLabsContracts2.V1.Convai.McpServers.ToolApprovals { get }
            var toolConfigs: ElevenLabsContracts2.V1.Convai.McpServers.ToolConfigs { get }
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServersResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.McpServers.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func get(mcpServerId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func update(mcpServerId: String, _ request: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.MCPServerResponseModel
            func delete(mcpServerId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.McpServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/mcp-servers"
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/mcp-servers"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/mcp-servers"
        \.mcpServerId
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/mcp-servers"
        \.mcpServerId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/mcp-servers"
        \.mcpServerId
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: ElevenLabs.MCPServerConfigInput

        public init(config: ElevenLabs.MCPServerConfigInput) {
            self.config = config
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ApprovalPolicy?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.PreToolSpeech?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.InterruptionMode?
        public var toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSoundBehavior?
        public var executionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ExecutionMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var responseTimeoutSecs: Int64?
        public var requestHeaders: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestHeaders]?
        public var requestMeta: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestMeta]?
        public var disableCompression: Bool?
        public var secretToken: ElevenLabs.ConvAISecretLocator?
        public var authConnection: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.AuthConnection?

        public init(
            approvalPolicy: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ApprovalPolicy? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.PreToolSpeech? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.InterruptionMode? = nil,
            toolCallSound: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSoundBehavior? = nil,
            executionMode: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ExecutionMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            responseTimeoutSecs: Int64? = nil,
            requestHeaders: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestHeaders]? = nil,
            requestMeta: [String: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestMeta]? = nil,
            disableCompression: Bool? = nil,
            secretToken: ElevenLabs.ConvAISecretLocator? = nil,
            authConnection: ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.AuthConnection? = nil
        ) {
            self.approvalPolicy = approvalPolicy
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.executionMode = executionMode
            self.largeResultHandling = largeResultHandling
            self.responseTimeoutSecs = responseTimeoutSecs
            self.requestHeaders = requestHeaders
            self.requestMeta = requestMeta
            self.disableCompression = disableCompression
            self.secretToken = secretToken
            self.authConnection = authConnection
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ApprovalPolicy {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.PreToolSpeech {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.InterruptionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSound {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ToolCallSoundBehavior {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.ExecutionMode {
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

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestHeaders {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .convAiSecretLocator(try ElevenLabs.ConvAISecretLocator.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["variable_name"]) { return .convAiDynamicVariable(try ElevenLabs.ConvAIDynamicVariable.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["env_var_label"]) { return .convAiEnvVarLocator(try ElevenLabs.ConvAIEnvVarLocator.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .convAiSecretLocator(let value): try ElevenLabs.ConvAISecretLocator.coder.json(value)
                case .convAiDynamicVariable(let value): try ElevenLabs.ConvAIDynamicVariable.coder.json(value)
                case .convAiEnvVarLocator(let value): try ElevenLabs.ConvAIEnvVarLocator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.RequestMeta {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .convAiSecretLocator(try ElevenLabs.ConvAISecretLocator.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["variable_name"]) { return .convAiDynamicVariable(try ElevenLabs.ConvAIDynamicVariable.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["env_var_label"]) { return .convAiEnvVarLocator(try ElevenLabs.ConvAIEnvVarLocator.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .convAiSecretLocator(let value): try ElevenLabs.ConvAISecretLocator.coder.json(value)
                case .convAiDynamicVariable(let value): try ElevenLabs.ConvAIDynamicVariable.coder.json(value)
                case .convAiEnvVarLocator(let value): try ElevenLabs.ConvAIEnvVarLocator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update.AuthConnection {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["auth_connection_id"]) { return .authConnectionLocator(try ElevenLabs.AuthConnectionLocator.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["env_var_label"]) { return .environmentAuthConnectionLocator(try ElevenLabs.EnvironmentAuthConnectionLocator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authConnectionLocator(let value): try ElevenLabs.AuthConnectionLocator.coder.json(value)
                case .environmentAuthConnectionLocator(let value): try ElevenLabs.EnvironmentAuthConnectionLocator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproveAll
        case requireApprovalAll
        case requireApprovalPerTool
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum RequestHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        indirect case convAiEnvVarLocator(ElevenLabs.ConvAIEnvVarLocator)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum RequestMeta: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        indirect case convAiEnvVarLocator(ElevenLabs.ConvAIEnvVarLocator)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Request.Update {
    public enum AuthConnection: Hashable, Sendable, JSON.Coded {
        indirect case authConnectionLocator(ElevenLabs.AuthConnectionLocator)
        indirect case environmentAuthConnectionLocator(ElevenLabs.EnvironmentAuthConnectionLocator)
        case other(JSON)
    }
}
