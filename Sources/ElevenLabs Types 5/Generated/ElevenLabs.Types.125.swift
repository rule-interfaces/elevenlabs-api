import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAISessionConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenAISessionConfigInput.TypeValue.realtime)
        public let type: ElevenLabs.OpenAISessionConfigInput.TypeValue
        public var model: ElevenLabs.OpenAISessionConfigInput.Model?
        public var instructions: String?
        public var outputModalities: [String]?
        public var audio: ElevenLabs.OpenAIAudioConfigInput?
        public var tools: [ElevenLabs.OpenAISessionConfigInput.Tools]?
        public var toolChoice: ElevenLabs.OpenAISessionConfigInput.ToolChoice?
        public var temperature: Double?
        public var maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigInput.MaxResponseOutputTokens?
        public var maxDurationSeconds: Int64?
        public var turnDetection: ElevenLabs.OpenAISessionConfigInput.TurnDetection?
        public var tracing: ElevenLabs.OpenAISessionConfigInput.Tracing?
        public var include: [String]?
        public var parallelToolCalls: Bool?
        public var reasoning: JSON?
        public var truncation: ElevenLabs.OpenAISessionConfigInput.Truncation?
        public var prompt: JSON?

        public init(
            model: ElevenLabs.OpenAISessionConfigInput.Model? = nil,
            instructions: String? = nil,
            outputModalities: [String]? = nil,
            audio: ElevenLabs.OpenAIAudioConfigInput? = nil,
            tools: [ElevenLabs.OpenAISessionConfigInput.Tools]? = nil,
            toolChoice: ElevenLabs.OpenAISessionConfigInput.ToolChoice? = nil,
            temperature: Double? = nil,
            maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigInput.MaxResponseOutputTokens? = nil,
            maxDurationSeconds: Int64? = nil,
            turnDetection: ElevenLabs.OpenAISessionConfigInput.TurnDetection? = nil,
            tracing: ElevenLabs.OpenAISessionConfigInput.Tracing? = nil,
            include: [String]? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: JSON? = nil,
            truncation: ElevenLabs.OpenAISessionConfigInput.Truncation? = nil,
            prompt: JSON? = nil
        ) {
            self.model = model
            self.instructions = instructions
            self.outputModalities = outputModalities
            self.audio = audio
            self.tools = tools
            self.toolChoice = toolChoice
            self.temperature = temperature
            self.maxResponseOutputTokens = maxResponseOutputTokens
            self.maxDurationSeconds = maxDurationSeconds
            self.turnDetection = turnDetection
            self.tracing = tracing
            self.include = include
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
        }

        private init(
            type: ElevenLabs.OpenAISessionConfigInput.TypeValue,
            model: ElevenLabs.OpenAISessionConfigInput.Model?,
            instructions: String?,
            outputModalities: [String]?,
            audio: ElevenLabs.OpenAIAudioConfigInput?,
            tools: [ElevenLabs.OpenAISessionConfigInput.Tools]?,
            toolChoice: ElevenLabs.OpenAISessionConfigInput.ToolChoice?,
            temperature: Double?,
            maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigInput.MaxResponseOutputTokens?,
            maxDurationSeconds: Int64?,
            turnDetection: ElevenLabs.OpenAISessionConfigInput.TurnDetection?,
            tracing: ElevenLabs.OpenAISessionConfigInput.Tracing?,
            include: [String]?,
            parallelToolCalls: Bool?,
            reasoning: JSON?,
            truncation: ElevenLabs.OpenAISessionConfigInput.Truncation?,
            prompt: JSON?
        ) {
            self.type = type
            self.model = model
            self.instructions = instructions
            self.outputModalities = outputModalities
            self.audio = audio
            self.tools = tools
            self.toolChoice = toolChoice
            self.temperature = temperature
            self.maxResponseOutputTokens = maxResponseOutputTokens
            self.maxDurationSeconds = maxDurationSeconds
            self.turnDetection = turnDetection
            self.tracing = tracing
            self.include = include
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension ElevenLabs.OpenAISessionConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenAISessionConfigInput.Model {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eleven_realtime_v1_mini": .elevenRealtimeV1Mini
            case "eleven_realtime_v1_max": .elevenRealtimeV1Max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevenRealtimeV1Mini: "eleven_realtime_v1_mini"
        case .elevenRealtimeV1Max: "eleven_realtime_v1_max"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.OpenAISessionConfigInput.Tools {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .openAimcpTool(try ElevenLabs.OpenAIMCPTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .openAiFunctionTool(try ElevenLabs.OpenAIFunctionTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openAiFunctionTool(let value): try ElevenLabs.OpenAIFunctionTool.coder.json(value)
                case .openAimcpTool(let value): try ElevenLabs.OpenAIMCPTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput.ToolChoice {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .openAiToolChoiceFunction(try ElevenLabs.OpenAIToolChoiceFunction.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .openAiToolChoiceFunction(let value): try ElevenLabs.OpenAIToolChoiceFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput.MaxResponseOutputTokens {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("inf")].contains(json) { return .inf(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .inf(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput.TurnDetection {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .openAiTurnDetection(try ElevenLabs.OpenAITurnDetection.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openAiTurnDetection(let value): try ElevenLabs.OpenAITurnDetection.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput.Tracing {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .openAiTracingConfiguration(try ElevenLabs.OpenAITracingConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .openAiTracingConfiguration(let value): try ElevenLabs.OpenAITracingConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput.Truncation {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenRealtimeV1Mini
        case elevenRealtimeV1Max
        case other(String)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case openAiFunctionTool(ElevenLabs.OpenAIFunctionTool)
        indirect case openAimcpTool(ElevenLabs.OpenAIMCPTool)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case openAiToolChoiceFunction(ElevenLabs.OpenAIToolChoiceFunction)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum MaxResponseOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum TurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case openAiTurnDetection(ElevenLabs.OpenAITurnDetection)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case openAiTracingConfiguration(ElevenLabs.OpenAITracingConfiguration)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigInput {
    public enum Truncation: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        case other(JSON)
    }
}
