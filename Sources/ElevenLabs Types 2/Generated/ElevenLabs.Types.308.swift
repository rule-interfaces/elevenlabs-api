public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiIntegrationWebhookOverrides: Hashable, Sendable, JSON.Coded {
        public var schemaOverrides: [String: ElevenLabs.ApiIntegrationWebhookOverrides.SchemaOverrides]?
        public var responseFilterMode: ElevenLabs.ApiIntegrationWebhookOverrides.ResponseFilterMode?
        public var responseFilters: [String]?
        public var requestHeaders: [String: ElevenLabs.ApiIntegrationWebhookOverrides.RequestHeaders]?

        public init(
            schemaOverrides: [String: ElevenLabs.ApiIntegrationWebhookOverrides.SchemaOverrides]? = nil,
            responseFilterMode: ElevenLabs.ApiIntegrationWebhookOverrides.ResponseFilterMode? = nil,
            responseFilters: [String]? = nil,
            requestHeaders: [String: ElevenLabs.ApiIntegrationWebhookOverrides.RequestHeaders]? = nil
        ) {
            self.schemaOverrides = schemaOverrides
            self.responseFilterMode = responseFilterMode
            self.responseFilters = responseFilters
            self.requestHeaders = requestHeaders
        }
    }
}

extension ElevenLabs.ApiIntegrationWebhookOverrides.SchemaOverrides {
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

extension ElevenLabs.ApiIntegrationWebhookOverrides.ResponseFilterMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "allow": .allow
            case "hide_all": .hideAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .allow: "allow"
        case .hideAll: "hide_all"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ApiIntegrationWebhookOverrides.RequestHeaders {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["variable_name"]) { return .convAiDynamicVariable(try ElevenLabs.ConvAIDynamicVariable.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .convAiDynamicVariable(let value): try ElevenLabs.ConvAIDynamicVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ApiIntegrationWebhookOverrides {
    public enum SchemaOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}

extension ElevenLabs.ApiIntegrationWebhookOverrides {
    public enum ResponseFilterMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case allow
        case hideAll
        case other(String)
    }
}

extension ElevenLabs.ApiIntegrationWebhookOverrides {
    public enum RequestHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        case other(JSON)
    }
}
