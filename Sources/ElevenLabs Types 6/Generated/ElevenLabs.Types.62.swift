import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SystemToolConfigOutput.TypeValue.system)
        public let type: ElevenLabs.SystemToolConfigOutput.TypeValue
        public var name: String
        public var params: ElevenLabs.SystemToolConfigOutput.Params
        public var description: String?
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.SystemToolConfigOutput.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.SystemToolConfigOutput.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.SystemToolConfigOutput.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.SystemToolConfigOutput.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.SystemToolConfigOutput.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?

        public init(
            name: String,
            params: ElevenLabs.SystemToolConfigOutput.Params,
            description: String? = nil,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.SystemToolConfigOutput.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.SystemToolConfigOutput.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.SystemToolConfigOutput.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.SystemToolConfigOutput.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.SystemToolConfigOutput.ToolErrorHandlingMode? = nil,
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
            type: ElevenLabs.SystemToolConfigOutput.TypeValue,
            name: String,
            params: ElevenLabs.SystemToolConfigOutput.Params,
            description: String?,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.SystemToolConfigOutput.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.SystemToolConfigOutput.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.SystemToolConfigOutput.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.SystemToolConfigOutput.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.SystemToolConfigOutput.ToolErrorHandlingMode?,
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

extension ElevenLabs.SystemToolConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SystemToolConfigOutput.InterruptionMode {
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

extension ElevenLabs.SystemToolConfigOutput.PreToolSpeech {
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

extension ElevenLabs.SystemToolConfigOutput.ToolCallSound {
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

extension ElevenLabs.SystemToolConfigOutput.ToolCallSoundBehavior {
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

extension ElevenLabs.SystemToolConfigOutput.ToolErrorHandlingMode {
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

extension ElevenLabs.SystemToolConfigOutput.Params {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["system_tool_type"] == .string("update_state") { return .updateStateToolConfigOutput(try ElevenLabs.UpdateStateToolConfigOutput.coder.parse(json: json)) }
                if json.isObject && json["system_tool_type"] == .string("transfer_to_agent") {
                    return .transferToAgentToolConfigOutput(try ElevenLabs.TransferToAgentToolConfigOutput.coder.parse(json: json))
                }
                if json.isObject && json["system_tool_type"] == .string("transfer_to_number") {
                    return .transferToNumberToolConfigOutput(try ElevenLabs.TransferToNumberToolConfigOutput.coder.parse(json: json))
                }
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
                case .transferToAgentToolConfigOutput(let value): try ElevenLabs.TransferToAgentToolConfigOutput.coder.json(value)
                case .transferToNumberToolConfigOutput(let value): try ElevenLabs.TransferToNumberToolConfigOutput.coder.json(value)
                case .skipTurnToolConfig(let value): try ElevenLabs.SkipTurnToolConfig.coder.json(value)
                case .playDtmfToolConfig(let value): try ElevenLabs.PlayDTMFToolConfig.coder.json(value)
                case .voicemailDetectionToolConfig(let value): try ElevenLabs.VoicemailDetectionToolConfig.coder.json(value)
                case .updateStateToolConfigOutput(let value): try ElevenLabs.UpdateStateToolConfigOutput.coder.json(value)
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

extension ElevenLabs.SystemToolConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.SystemToolConfigOutput {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case endCallToolConfig(ElevenLabs.EndCallToolConfig)
        indirect case languageDetectionToolConfig(ElevenLabs.LanguageDetectionToolConfig)
        indirect case transferToAgentToolConfigOutput(ElevenLabs.TransferToAgentToolConfigOutput)
        indirect case transferToNumberToolConfigOutput(ElevenLabs.TransferToNumberToolConfigOutput)
        indirect case skipTurnToolConfig(ElevenLabs.SkipTurnToolConfig)
        indirect case playDtmfToolConfig(ElevenLabs.PlayDTMFToolConfig)
        indirect case voicemailDetectionToolConfig(ElevenLabs.VoicemailDetectionToolConfig)
        indirect case updateStateToolConfigOutput(ElevenLabs.UpdateStateToolConfigOutput)
        indirect case knowledgeBaseRagToolConfig(ElevenLabs.KnowledgeBaseRagToolConfig)
        indirect case knowledgeBaseToolConfig(ElevenLabs.KnowledgeBaseToolConfig)
        indirect case startProcedureToolConfig(ElevenLabs.StartProcedureToolConfig)
        indirect case endProcedureToolConfig(ElevenLabs.EndProcedureToolConfig)
        case other(JSON)
    }
}
