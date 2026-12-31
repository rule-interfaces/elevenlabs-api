public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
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

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnvironmentVariables: EnvironmentVariables.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariablesListResponse
            func create(_ request: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse
            func get(envVarId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse
            func update(envVarId: String, _ request: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse
            func delete(envVarId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/environment-variables"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/environment-variables"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.CreateBody.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/environment-variables"
        \.envVarId
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/environment-variables"
        \.envVarId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/environment-variables"
        \.envVarId
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var label: String?
        public var environment: String?
        public var type: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.TypeValue?

        public init(
            cursor: String? = nil,
            pageSize: Int64? = nil,
            label: String? = nil,
            environment: String? = nil,
            type: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.TypeValue? = nil
        ) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.label = label
            self.environment = environment
            self.type = type
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createStringEnvironmentVariableRequest(ElevenLabs.CreateStringEnvironmentVariableRequest)
        indirect case createSecretEnvironmentVariableRequest(ElevenLabs.CreateSecretEnvironmentVariableRequest)
        indirect case createAuthConnectionEnvironmentVariableRequest(ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var values: [String: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.Values?]

        public init(values: [String: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.Values?]) {
            self.values = values
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case string
        case secret
        case authConnection = "auth_connection"
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.CreateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("string") { return .createStringEnvironmentVariableRequest(try ElevenLabs.CreateStringEnvironmentVariableRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("secret") { return .createSecretEnvironmentVariableRequest(try ElevenLabs.CreateSecretEnvironmentVariableRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auth_connection") {
                    return .createAuthConnectionEnvironmentVariableRequest(try ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createStringEnvironmentVariableRequest(let value): try ElevenLabs.CreateStringEnvironmentVariableRequest.coder.json(value)
                case .createSecretEnvironmentVariableRequest(let value): try ElevenLabs.CreateSecretEnvironmentVariableRequest.coder.json(value)
                case .createAuthConnectionEnvironmentVariableRequest(let value): try ElevenLabs.CreateAuthConnectionEnvironmentVariableRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.Values {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["secret_id"]) { return .environmentVariableSecretValueRequest(try ElevenLabs.EnvironmentVariableSecretValueRequest.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["auth_connection_id"]) {
                    return .environmentVariableAuthConnectionValueRequest(try ElevenLabs.EnvironmentVariableAuthConnectionValueRequest.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .environmentVariableSecretValueRequest(let value): try ElevenLabs.EnvironmentVariableSecretValueRequest.coder.json(value)
                case .environmentVariableAuthConnectionValueRequest(let value): try ElevenLabs.EnvironmentVariableAuthConnectionValueRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case environmentVariableSecretValueRequest(ElevenLabs.EnvironmentVariableSecretValueRequest)
        indirect case environmentVariableAuthConnectionValueRequest(ElevenLabs.EnvironmentVariableAuthConnectionValueRequest)
        case other(JSON)
    }
}
