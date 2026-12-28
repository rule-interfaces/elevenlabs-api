public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineConfig: Hashable, Sendable, JSON.Coded {
        public var wsUrl: String
        public var requestHeaders: [String: ElevenLabs.SpeechEngineConfig.RequestHeaders]?

        public init(wsUrl: String, requestHeaders: [String: ElevenLabs.SpeechEngineConfig.RequestHeaders]? = nil) {
            self.wsUrl = wsUrl
            self.requestHeaders = requestHeaders
        }
    }
}

extension ElevenLabs.SpeechEngineConfig.RequestHeaders {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .convAiSecretLocator(try ElevenLabs.ConvAISecretLocator.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["variable_name"]) { return .convAiDynamicVariable(try ElevenLabs.ConvAIDynamicVariable.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .convAiSecretLocator(let value): try ElevenLabs.ConvAISecretLocator.coder.json(value)
                case .convAiDynamicVariable(let value): try ElevenLabs.ConvAIDynamicVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SpeechEngineConfig {
    public enum RequestHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        case other(JSON)
    }
}
