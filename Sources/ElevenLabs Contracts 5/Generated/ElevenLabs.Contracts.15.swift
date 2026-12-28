import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Procedures: Procedures.Interface, Sendable {
        public protocol Interface {
            func list(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders
            ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionProcedureResponse]
            func create(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProcedure
            func replace(
                agentId: String,
                procedureId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProcedure
            func delete(
                agentId: String,
                procedureId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders
            ) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/customer-facing-agents"
        \.agentId
        "procedures"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/customer-facing-agents"
        \.agentId
        "procedures"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/customer-facing-agents"
        \.agentId
        "procedures"
        \.procedureId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/customer-facing-agents"
        \.agentId
        "procedures"
        \.procedureId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var trigger: String
        public var body: String?

        public init(name: String, trigger: String, body: String? = nil) {
            self.name = name
            self.trigger = trigger
            self.body = body
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var trigger: String
        public var body: String?

        public init(name: String, trigger: String, body: String? = nil) {
            self.name = name
            self.trigger = trigger
            self.body = body
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
