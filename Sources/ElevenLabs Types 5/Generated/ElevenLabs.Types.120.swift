public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPServerConfigOutput: Hashable, Sendable, JSON.Coded {
        public var url: ElevenLabs.MCPServerConfigOutput.Url
        public var name: String
        public var approvalPolicy: ElevenLabs.MCPServerConfigOutput.ApprovalPolicy?
        public var toolApprovalHashes: [ElevenLabs.MCPToolApprovalHash]?
        public var transport: ElevenLabs.MCPServerConfigOutput.Transport?
        public var secretToken: ElevenLabs.MCPServerConfigOutput.SecretToken?
        public var requestHeaders: [String: ElevenLabs.MCPServerConfigOutput.RequestHeaders]?
        public var requestMeta: [String: ElevenLabs.MCPServerConfigOutput.RequestMeta]?
        public var authConnection: ElevenLabs.MCPServerConfigOutput.AuthConnection?
        public var description: String?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.MCPServerConfigOutput.PreToolSpeech?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.MCPServerConfigOutput.InterruptionMode?
        public var toolCallSound: ElevenLabs.MCPServerConfigOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.MCPServerConfigOutput.ToolCallSoundBehavior?
        public var executionMode: ElevenLabs.MCPServerConfigOutput.ExecutionMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var responseTimeoutSecs: Int64?
        public var toolConfigOverrides: [ElevenLabs.MCPToolConfigOverrideOutput]?
        public var disableCompression: Bool?

        public init(
            url: ElevenLabs.MCPServerConfigOutput.Url,
            name: String,
            approvalPolicy: ElevenLabs.MCPServerConfigOutput.ApprovalPolicy? = nil,
            toolApprovalHashes: [ElevenLabs.MCPToolApprovalHash]? = nil,
            transport: ElevenLabs.MCPServerConfigOutput.Transport? = nil,
            secretToken: ElevenLabs.MCPServerConfigOutput.SecretToken? = nil,
            requestHeaders: [String: ElevenLabs.MCPServerConfigOutput.RequestHeaders]? = nil,
            requestMeta: [String: ElevenLabs.MCPServerConfigOutput.RequestMeta]? = nil,
            authConnection: ElevenLabs.MCPServerConfigOutput.AuthConnection? = nil,
            description: String? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.MCPServerConfigOutput.PreToolSpeech? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.MCPServerConfigOutput.InterruptionMode? = nil,
            toolCallSound: ElevenLabs.MCPServerConfigOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.MCPServerConfigOutput.ToolCallSoundBehavior? = nil,
            executionMode: ElevenLabs.MCPServerConfigOutput.ExecutionMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            responseTimeoutSecs: Int64? = nil,
            toolConfigOverrides: [ElevenLabs.MCPToolConfigOverrideOutput]? = nil,
            disableCompression: Bool? = nil
        ) {
            self.url = url
            self.name = name
            self.approvalPolicy = approvalPolicy
            self.toolApprovalHashes = toolApprovalHashes
            self.transport = transport
            self.secretToken = secretToken
            self.requestHeaders = requestHeaders
            self.requestMeta = requestMeta
            self.authConnection = authConnection
            self.description = description
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.executionMode = executionMode
            self.largeResultHandling = largeResultHandling
            self.responseTimeoutSecs = responseTimeoutSecs
            self.toolConfigOverrides = toolConfigOverrides
            self.disableCompression = disableCompression
        }
    }
}

extension ElevenLabs.MCPServerConfigOutput.ApprovalPolicy {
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

extension ElevenLabs.MCPServerConfigOutput.Transport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SSE": .sse
            case "STREAMABLE_HTTP": .streamableHttp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sse: "SSE"
        case .streamableHttp: "STREAMABLE_HTTP"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MCPServerConfigOutput.Url {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .convAiSecretLocator(try ElevenLabs.ConvAISecretLocator.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .convAiSecretLocator(let value): try ElevenLabs.ConvAISecretLocator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MCPServerConfigOutput.SecretToken {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["name", "encrypted_value", "nonce", "id"]) {
                    return .convAiUserSecretDbModel(try ElevenLabs.ConvAIUserSecretDBModel.coder.parse(json: json))
                }
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .convAiSecretLocator(try ElevenLabs.ConvAISecretLocator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .convAiSecretLocator(let value): try ElevenLabs.ConvAISecretLocator.coder.json(value)
                case .convAiUserSecretDbModel(let value): try ElevenLabs.ConvAIUserSecretDBModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.MCPServerConfigOutput.RequestHeaders {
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

extension ElevenLabs.MCPServerConfigOutput.RequestMeta {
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

extension ElevenLabs.MCPServerConfigOutput.AuthConnection {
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

extension ElevenLabs.MCPServerConfigOutput.PreToolSpeech {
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

extension ElevenLabs.MCPServerConfigOutput.InterruptionMode {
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

extension ElevenLabs.MCPServerConfigOutput.ToolCallSound {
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

extension ElevenLabs.MCPServerConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.MCPServerConfigOutput.ExecutionMode {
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

extension ElevenLabs.MCPServerConfigOutput {
    public enum ApprovalPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoApproveAll
        case requireApprovalAll
        case requireApprovalPerTool
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum Transport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sse
        case streamableHttp
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum Url: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        case other(JSON)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum SecretToken: Hashable, Sendable, JSON.Coded {
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiUserSecretDbModel(ElevenLabs.ConvAIUserSecretDBModel)
        case other(JSON)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum RequestHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        indirect case convAiEnvVarLocator(ElevenLabs.ConvAIEnvVarLocator)
        case other(JSON)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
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

extension ElevenLabs.MCPServerConfigOutput {
    public enum AuthConnection: Hashable, Sendable, JSON.Coded {
        indirect case authConnectionLocator(ElevenLabs.AuthConnectionLocator)
        indirect case environmentAuthConnectionLocator(ElevenLabs.EnvironmentAuthConnectionLocator)
        case other(JSON)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.MCPServerConfigOutput {
    public enum ExecutionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case postToolSpeech
        case async
        case other(String)
    }
}
