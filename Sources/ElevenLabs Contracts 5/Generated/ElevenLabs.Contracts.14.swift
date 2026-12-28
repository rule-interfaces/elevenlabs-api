import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_1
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
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(
                agentId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentRule
            func replace(
                agentId: String,
                ruleId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentRule
            func delete(
                agentId: String,
                ruleId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders
            ) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/customer-facing-agents"
        \.agentId
        "rules"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/customer-facing-agents"
        \.agentId
        "rules"
        \.ruleId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/customer-facing-agents"
        \.agentId
        "rules"
        \.ruleId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.Priority?

        public init(title: String, description: String, priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.Priority? = nil) {
            self.title = title
            self.description = description
            self.priority = priority
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var description: String
        public var priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.Priority?

        public init(title: String, description: String, priority: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.Priority? = nil) {
            self.title = title
            self.description = description
            self.priority = priority
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "suggestion": .suggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .suggestion: "suggestion"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case suggestion
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "suggestion": .suggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .suggestion: "suggestion"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.Replace {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case suggestion
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Rules.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
