public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookToolApiSchemaConfigOutput: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var requestHeaders: [String: ElevenLabs.WebhookToolApiSchemaConfigOutput.RequestHeaders]?
        public var method: ElevenLabs.WebhookToolApiSchemaConfigOutput.Method?
        public var pathParamsSchema: [String: ElevenLabs.LiteralJsonSchemaProperty]?
        public var queryParamsSchema: ElevenLabs.QueryParamsJsonSchemaOutput?
        public var requestBodySchema: ElevenLabs.ObjectJsonSchemaPropertyOutput?
        public var responseBodySchema: ElevenLabs.ObjectJsonSchemaPropertyOutput?
        public var responseFilter: ElevenLabs.ResponseFilter?
        public var contentType: ElevenLabs.WebhookToolApiSchemaConfigOutput.ContentType?
        public var authResolvedParams: [String]?
        public var authConnection: ElevenLabs.WebhookToolApiSchemaConfigOutput.AuthConnection?

        public init(
            url: String,
            requestHeaders: [String: ElevenLabs.WebhookToolApiSchemaConfigOutput.RequestHeaders]? = nil,
            method: ElevenLabs.WebhookToolApiSchemaConfigOutput.Method? = nil,
            pathParamsSchema: [String: ElevenLabs.LiteralJsonSchemaProperty]? = nil,
            queryParamsSchema: ElevenLabs.QueryParamsJsonSchemaOutput? = nil,
            requestBodySchema: ElevenLabs.ObjectJsonSchemaPropertyOutput? = nil,
            responseBodySchema: ElevenLabs.ObjectJsonSchemaPropertyOutput? = nil,
            responseFilter: ElevenLabs.ResponseFilter? = nil,
            contentType: ElevenLabs.WebhookToolApiSchemaConfigOutput.ContentType? = nil,
            authResolvedParams: [String]? = nil,
            authConnection: ElevenLabs.WebhookToolApiSchemaConfigOutput.AuthConnection? = nil
        ) {
            self.url = url
            self.requestHeaders = requestHeaders
            self.method = method
            self.pathParamsSchema = pathParamsSchema
            self.queryParamsSchema = queryParamsSchema
            self.requestBodySchema = requestBodySchema
            self.responseBodySchema = responseBodySchema
            self.responseFilter = responseFilter
            self.contentType = contentType
            self.authResolvedParams = authResolvedParams
            self.authConnection = authConnection
        }
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput.RequestHeaders {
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

extension ElevenLabs.WebhookToolApiSchemaConfigOutput.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application/json": .applicationJson
            case "application/x-www-form-urlencoded": .applicationXWwwFormUrlencoded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .applicationJson: "application/json"
        case .applicationXWwwFormUrlencoded: "application/x-www-form-urlencoded"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput.AuthConnection {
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

extension ElevenLabs.WebhookToolApiSchemaConfigOutput {
    public enum RequestHeaders: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case convAiSecretLocator(ElevenLabs.ConvAISecretLocator)
        indirect case convAiDynamicVariable(ElevenLabs.ConvAIDynamicVariable)
        indirect case convAiEnvVarLocator(ElevenLabs.ConvAIEnvVarLocator)
        case other(JSON)
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case other(String)
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case applicationJson
        case applicationXWwwFormUrlencoded
        case other(String)
    }
}

extension ElevenLabs.WebhookToolApiSchemaConfigOutput {
    public enum AuthConnection: Hashable, Sendable, JSON.Coded {
        indirect case authConnectionLocator(ElevenLabs.AuthConnectionLocator)
        indirect case environmentAuthConnectionLocator(ElevenLabs.EnvironmentAuthConnectionLocator)
        case other(JSON)
    }
}
