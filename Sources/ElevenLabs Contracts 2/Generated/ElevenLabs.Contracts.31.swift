public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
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
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            var dependentAgents: ElevenLabsContracts2.V1.Convai.Tools.DependentAgents { get }
            var executions: ElevenLabsContracts2.V1.Convai.Tools.Executions { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolsResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.Tools.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel
            func get(toolId: String, _ query: ElevenLabsContracts2.V1.Convai.Tools.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel
            func update(toolId: String, _ request: ElevenLabsContracts2.V1.Convai.Tools.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel
            func delete(toolId: String, _ query: ElevenLabsContracts2.V1.Convai.Tools.Request.DeleteQuery) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Tools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tools"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/tools"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Tools.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tools"
        \.toolId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Tools.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/tools"
        \.toolId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Tools.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/tools"
        \.toolId
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Tools.Request.DeleteQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var search: String?
        public var pageSize: Int64?
        public var showOnlyOwnedDocuments: Bool?
        public var createdByUserId: String?
        public var types: [ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.Types]?
        public var sortDirection: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortDirection?
        public var sortBy: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortBy?
        public var usedByAgentId: String?
        public var cursor: String?

        public init(
            search: String? = nil,
            pageSize: Int64? = nil,
            showOnlyOwnedDocuments: Bool? = nil,
            createdByUserId: String? = nil,
            types: [ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.Types]? = nil,
            sortDirection: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortDirection? = nil,
            sortBy: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortBy? = nil,
            usedByAgentId: String? = nil,
            cursor: String? = nil
        ) {
            self.search = search
            self.pageSize = pageSize
            self.showOnlyOwnedDocuments = showOnlyOwnedDocuments
            self.createdByUserId = createdByUserId
            self.types = types
            self.sortDirection = sortDirection
            self.sortBy = sortBy
            self.usedByAgentId = usedByAgentId
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Create.ToolConfig
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigInput]?

        public init(toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Create.ToolConfig, responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil) {
            self.toolConfig = toolConfig
            self.responseMocks = responseMocks
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Update.ToolConfig
        public var responseMocks: [ElevenLabs.ToolResponseMockConfigInput]?

        public init(toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Update.ToolConfig, responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil) {
            self.toolConfig = toolConfig
            self.responseMocks = responseMocks
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case webhook
        case client
        case apiIntegrationWebhook = "api_integration_webhook"
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.Create.ToolConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webhook") { return .webhookToolConfigInput(try ElevenLabs.WebhookToolConfigInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("client") { return .clientToolConfigInput(try ElevenLabs.ClientToolConfigInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .systemToolConfigInput(try ElevenLabs.SystemToolConfigInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webhookToolConfigInput(let value): try ElevenLabs.WebhookToolConfigInput.coder.json(value)
                case .clientToolConfigInput(let value): try ElevenLabs.ClientToolConfigInput.coder.json(value)
                case .systemToolConfigInput(let value): try ElevenLabs.SystemToolConfigInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.Create {
    public enum ToolConfig: Hashable, Sendable, JSON.Coded {
        indirect case webhookToolConfigInput(ElevenLabs.WebhookToolConfigInput)
        indirect case clientToolConfigInput(ElevenLabs.ClientToolConfigInput)
        indirect case systemToolConfigInput(ElevenLabs.SystemToolConfigInput)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.Update.ToolConfig {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webhook") { return .webhookToolConfigInput(try ElevenLabs.WebhookToolConfigInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("client") { return .clientToolConfigInput(try ElevenLabs.ClientToolConfigInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("system") { return .systemToolConfigInput(try ElevenLabs.SystemToolConfigInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webhookToolConfigInput(let value): try ElevenLabs.WebhookToolConfigInput.coder.json(value)
                case .clientToolConfigInput(let value): try ElevenLabs.ClientToolConfigInput.coder.json(value)
                case .systemToolConfigInput(let value): try ElevenLabs.SystemToolConfigInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Request.Update {
    public enum ToolConfig: Hashable, Sendable, JSON.Coded {
        indirect case webhookToolConfigInput(ElevenLabs.WebhookToolConfigInput)
        indirect case clientToolConfigInput(ElevenLabs.ClientToolConfigInput)
        indirect case systemToolConfigInput(ElevenLabs.SystemToolConfigInput)
        case other(JSON)
    }
}
