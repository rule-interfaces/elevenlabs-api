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
    public struct TransferRules: TransferRules.Interface, Sendable {
        public protocol Interface {
            func create(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionTransferRule
            func replace(
                agentId: String,
                ruleId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionTransferRule
            func delete(
                agentId: String,
                ruleId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders
            ) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/customer-facing-agents"
        \.agentId
        "transfer-rules"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/customer-facing-agents"
        \.agentId
        "transfer-rules"
        \.ruleId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/customer-facing-agents"
        \.agentId
        "transfer-rules"
        \.ruleId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var phoneNumber: String
        public var condition: String
        public var postDialDigits: String?

        public init(label: String, phoneNumber: String, condition: String, postDialDigits: String? = nil) {
            self.label = label
            self.phoneNumber = phoneNumber
            self.condition = condition
            self.postDialDigits = postDialDigits
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var phoneNumber: String
        public var condition: String
        public var postDialDigits: String?

        public init(label: String, phoneNumber: String, condition: String, postDialDigits: String? = nil) {
            self.label = label
            self.phoneNumber = phoneNumber
            self.condition = condition
            self.postDialDigits = postDialDigits
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.TransferRules.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
