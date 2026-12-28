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

extension ElevenLabsContracts4.V1.Support {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SlaPolicies: SlaPolicies.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Support.SlaPolicies.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketSLAPolicyResponse
            func create(_ request: ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse
            func get(policyId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse
            func update(policyId: String, _ request: ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/sla-policies"
        HTTP.Query.form(ElevenLabsContracts4.V1.Support.SlaPolicies.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/support/sla-policies"
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/sla-policies"
        \.policyId
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/support/sla-policies"
        \.policyId
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeArchived: Bool?
        public var pageSize: Int64?
        public var cursor: String?

        public init(includeArchived: Bool? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.includeArchived = includeArchived
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var targets: [ElevenLabs.TicketSLAPolicyTargetInput]
        public var description: String?

        public init(name: String, targets: [ElevenLabs.TicketSLAPolicyTargetInput], description: String? = nil) {
            self.name = name
            self.targets = targets
            self.description = description
        }
    }
}

extension ElevenLabsContracts4.V1.Support.SlaPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var targets: [ElevenLabs.TicketSLAPolicyTargetInput]?
        public var archived: Bool?

        public init(name: String? = nil, description: String? = nil, targets: [ElevenLabs.TicketSLAPolicyTargetInput]? = nil, archived: Bool? = nil) {
            self.name = name
            self.description = description
            self.targets = targets
            self.archived = archived
        }
    }
}
