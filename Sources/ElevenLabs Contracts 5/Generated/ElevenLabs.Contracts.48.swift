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

extension ElevenLabsContracts5.V1.Reception.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionTeamInviteResponse]
            func create(
                _ headers: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create
            ) async throws(ElevenLabs.Failure) -> [String: String]
            func delete(
                _ headers: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Delete
            ) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/team/invites"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/team/invites"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/team/invites"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Delete.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.Role?

        public init(email: String, role: ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.Role? = nil) {
            self.email = email
            self.role = role
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Invites.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
