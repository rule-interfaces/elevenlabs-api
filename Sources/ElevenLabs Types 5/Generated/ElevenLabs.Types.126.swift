import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAISessionConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenAISessionConfigOutput.TypeValue.realtime)
        public let type: ElevenLabs.OpenAISessionConfigOutput.TypeValue
        public var model: ElevenLabs.OpenAISessionConfigOutput.Model?
        public var instructions: String?
        public var outputModalities: [String]?
        public var audio: ElevenLabs.OpenAIAudioConfigOutput?
        public var tools: [ElevenLabs.OpenAISessionConfigOutput.Tools]?
        public var toolChoice: ElevenLabs.OpenAISessionConfigOutput.ToolChoice?
        public var temperature: Double?
        public var maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigOutput.MaxResponseOutputTokens?
        public var maxDurationSeconds: Int64?
        public var tracing: ElevenLabs.OpenAISessionConfigOutput.Tracing?

        public init(
            model: ElevenLabs.OpenAISessionConfigOutput.Model? = nil,
            instructions: String? = nil,
            outputModalities: [String]? = nil,
            audio: ElevenLabs.OpenAIAudioConfigOutput? = nil,
            tools: [ElevenLabs.OpenAISessionConfigOutput.Tools]? = nil,
            toolChoice: ElevenLabs.OpenAISessionConfigOutput.ToolChoice? = nil,
            temperature: Double? = nil,
            maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigOutput.MaxResponseOutputTokens? = nil,
            maxDurationSeconds: Int64? = nil,
            tracing: ElevenLabs.OpenAISessionConfigOutput.Tracing? = nil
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
            self.tracing = tracing
            self.type = .realtime
        }

        private init(
            type: ElevenLabs.OpenAISessionConfigOutput.TypeValue,
            model: ElevenLabs.OpenAISessionConfigOutput.Model?,
            instructions: String?,
            outputModalities: [String]?,
            audio: ElevenLabs.OpenAIAudioConfigOutput?,
            tools: [ElevenLabs.OpenAISessionConfigOutput.Tools]?,
            toolChoice: ElevenLabs.OpenAISessionConfigOutput.ToolChoice?,
            temperature: Double?,
            maxResponseOutputTokens: ElevenLabs.OpenAISessionConfigOutput.MaxResponseOutputTokens?,
            maxDurationSeconds: Int64?,
            tracing: ElevenLabs.OpenAISessionConfigOutput.Tracing?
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
            self.tracing = tracing
        }
    }
}

extension ElevenLabs.OpenAISessionConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenAISessionConfigOutput.Model {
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

extension ElevenLabs.OpenAISessionConfigOutput.Tools {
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

extension ElevenLabs.OpenAISessionConfigOutput.ToolChoice {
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

extension ElevenLabs.OpenAISessionConfigOutput.MaxResponseOutputTokens {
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

extension ElevenLabs.OpenAISessionConfigOutput.Tracing {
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

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum Model: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenRealtimeV1Mini
        case elevenRealtimeV1Max
        case other(String)
    }
}

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case openAiFunctionTool(ElevenLabs.OpenAIFunctionTool)
        indirect case openAimcpTool(ElevenLabs.OpenAIMCPTool)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case openAiToolChoiceFunction(ElevenLabs.OpenAIToolChoiceFunction)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum MaxResponseOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension ElevenLabs.OpenAISessionConfigOutput {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case openAiTracingConfiguration(ElevenLabs.OpenAITracingConfiguration)
        case other(JSON)
    }
}
