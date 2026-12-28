import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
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

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerFacingAgents: CustomerFacingAgents.Interface, Sendable {
        public protocol Interface {
            var rules: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules { get }
            var procedures: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Procedures { get }
            var transferRules: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules { get }
            var conversations: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations { get }
            func list(_ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionCustomerFacingAgentResponse]
            func update(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionCustomerFacingAgentResponse
            func activate(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionCustomerFacingAgentResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/customer-facing-agents"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/customer-facing-agents"
        \.agentId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/customer-facing-agents"
        \.agentId
        "activate"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: ElevenLabs.ReceptionCustomerFacingConfigPatch?
        public var name: String?
        public var widget: ElevenLabs.ReceptionWidgetAppearance?

        public init(config: ElevenLabs.ReceptionCustomerFacingConfigPatch? = nil, name: String? = nil, widget: ElevenLabs.ReceptionWidgetAppearance? = nil) {
            self.config = config
            self.name = name
            self.widget = widget
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Request.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
