public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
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
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var dependencies: ElevenLabsContracts2.V1.Convai.Secrets.Dependencies { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.Secrets.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetWorkspaceSecretsResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.Secrets.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.PostWorkspaceSecretResponseModel
            func get(secretId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIWorkspaceStoredSecretConfig
            func update(secretId: String, _ request: ElevenLabsContracts2.V1.Convai.Secrets.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.PostWorkspaceSecretResponseModel
            func delete(secretId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/secrets"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Secrets.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/secrets"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Secrets.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/secrets"
        \.secretId
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/secrets"
        \.secretId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Secrets.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/secrets"
        \.secretId
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var dependencyLimit: Int64?
        public var search: String?
        public var includeDependencies: Bool?
        public var cursor: String?

        public init(pageSize: Int64? = nil, dependencyLimit: Int64? = nil, search: String? = nil, includeDependencies: Bool? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.dependencyLimit = dependencyLimit
            self.search = search
            self.includeDependencies = includeDependencies
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabsContracts2.V1.Convai.Secrets.Request.Create.TypeValue
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
            self.type = .new
        }

        private init(type: ElevenLabsContracts2.V1.Convai.Secrets.Request.Create.TypeValue, name: String, value: String) {
            self.type = type
            self.name = name
            self.value = value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabsContracts2.V1.Convai.Secrets.Request.Update.TypeValue
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
            self.type = .update
        }

        private init(type: ElevenLabsContracts2.V1.Convai.Secrets.Request.Update.TypeValue, name: String, value: String) {
            self.type = type
            self.name = name
            self.value = value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case new
    }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.Secrets.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}
