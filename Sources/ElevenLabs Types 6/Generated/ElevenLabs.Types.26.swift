import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemToolConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SystemToolConfigInput.TypeValue.system)
        public let type: ElevenLabs.SystemToolConfigInput.TypeValue
        public var name: String
        public var params: ElevenLabs.SystemToolConfigInput.Params
        public var description: String?
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.SystemToolConfigInput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.SystemToolConfigInput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.SystemToolConfigInput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.SystemToolConfigInput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.SystemToolConfigInput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?

        public init(
            name: String,
            params: ElevenLabs.SystemToolConfigInput.Params,
            description: String? = nil,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.SystemToolConfigInput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.SystemToolConfigInput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.SystemToolConfigInput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.SystemToolConfigInput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.SystemToolConfigInput.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil
        ) {
            self.name = name
            self.params = params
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
            self.type = .system
        }

        private init(
            type: ElevenLabs.SystemToolConfigInput.TypeValue,
            name: String,
            params: ElevenLabs.SystemToolConfigInput.Params,
            description: String?,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.SystemToolConfigInput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.SystemToolConfigInput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.SystemToolConfigInput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.SystemToolConfigInput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.SystemToolConfigInput.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?
        ) {
            self.type = type
            self.name = name
            self.params = params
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
        }
    }
}

extension ElevenLabs.SystemToolConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SystemToolConfigInput.InterruptionMode {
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

extension ElevenLabs.SystemToolConfigInput.PreToolSpeech {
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

extension ElevenLabs.SystemToolConfigInput.ToolCallSound {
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

extension ElevenLabs.SystemToolConfigInput.ToolCallSoundBehavior {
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

extension ElevenLabs.SystemToolConfigInput.ToolErrorHandlingMode {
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

extension ElevenLabs.SystemToolConfigInput.Params {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["system_tool_type"] == .string("transfer_to_agent") {
                    return .transferToAgentToolConfigInput(try ElevenLabs.TransferToAgentToolConfigInput.coder.parse(json: json))
                }
                if json.isObject && json["system_tool_type"] == .string("transfer_to_number") {
                    return .transferToNumberToolConfigInput(try ElevenLabs.TransferToNumberToolConfigInput.coder.parse(json: json))
                }
                if json.isObject && json["system_tool_type"] == .string("update_state") { return .updateStateToolConfigInput(try ElevenLabs.UpdateStateToolConfigInput.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("end_call") { return .endCallToolConfig(try ElevenLabs.EndCallToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("language_detection") {
                    return .languageDetectionToolConfig(try ElevenLabs.LanguageDetectionToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["system_tool_type"] == .string("skip_turn") { return .skipTurnToolConfig(try ElevenLabs.SkipTurnToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("play_keypad_touch_tone") { return .playDtmfToolConfig(try ElevenLabs.PlayDTMFToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("voicemail_detection") {
                    return .voicemailDetectionToolConfig(try ElevenLabs.VoicemailDetectionToolConfig.coder.parse(json: json))
                }
                if json.isObject && json["system_tool_type"] == .string("knowledge_base_rag") { return .knowledgeBaseRagToolConfig(try ElevenLabs.KnowledgeBaseRagToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("knowledge_base") { return .knowledgeBaseToolConfig(try ElevenLabs.KnowledgeBaseToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("start_procedure") { return .startProcedureToolConfig(try ElevenLabs.StartProcedureToolConfig.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("end_procedure") { return .endProcedureToolConfig(try ElevenLabs.EndProcedureToolConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .endCallToolConfig(let value): try ElevenLabs.EndCallToolConfig.coder.json(value)
                case .languageDetectionToolConfig(let value): try ElevenLabs.LanguageDetectionToolConfig.coder.json(value)
                case .transferToAgentToolConfigInput(let value): try ElevenLabs.TransferToAgentToolConfigInput.coder.json(value)
                case .transferToNumberToolConfigInput(let value): try ElevenLabs.TransferToNumberToolConfigInput.coder.json(value)
                case .skipTurnToolConfig(let value): try ElevenLabs.SkipTurnToolConfig.coder.json(value)
                case .playDtmfToolConfig(let value): try ElevenLabs.PlayDTMFToolConfig.coder.json(value)
                case .voicemailDetectionToolConfig(let value): try ElevenLabs.VoicemailDetectionToolConfig.coder.json(value)
                case .updateStateToolConfigInput(let value): try ElevenLabs.UpdateStateToolConfigInput.coder.json(value)
                case .knowledgeBaseRagToolConfig(let value): try ElevenLabs.KnowledgeBaseRagToolConfig.coder.json(value)
                case .knowledgeBaseToolConfig(let value): try ElevenLabs.KnowledgeBaseToolConfig.coder.json(value)
                case .startProcedureToolConfig(let value): try ElevenLabs.StartProcedureToolConfig.coder.json(value)
                case .endProcedureToolConfig(let value): try ElevenLabs.EndProcedureToolConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigInput {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case endCallToolConfig(ElevenLabs.EndCallToolConfig)
        indirect case languageDetectionToolConfig(ElevenLabs.LanguageDetectionToolConfig)
        indirect case transferToAgentToolConfigInput(ElevenLabs.TransferToAgentToolConfigInput)
        indirect case transferToNumberToolConfigInput(ElevenLabs.TransferToNumberToolConfigInput)
        indirect case skipTurnToolConfig(ElevenLabs.SkipTurnToolConfig)
        indirect case playDtmfToolConfig(ElevenLabs.PlayDTMFToolConfig)
        indirect case voicemailDetectionToolConfig(ElevenLabs.VoicemailDetectionToolConfig)
        indirect case updateStateToolConfigInput(ElevenLabs.UpdateStateToolConfigInput)
        indirect case knowledgeBaseRagToolConfig(ElevenLabs.KnowledgeBaseRagToolConfig)
        indirect case knowledgeBaseToolConfig(ElevenLabs.KnowledgeBaseToolConfig)
        indirect case startProcedureToolConfig(ElevenLabs.StartProcedureToolConfig)
        indirect case endProcedureToolConfig(ElevenLabs.EndProcedureToolConfig)
        case other(JSON)
    }
}
