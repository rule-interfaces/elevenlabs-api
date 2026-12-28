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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionTeamMemberResponse]
            func update(
                userId: String,
                _ headers: ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders,
                _ request: ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update
            ) async throws(ElevenLabs.Failure) -> [String: String]
            func delete(userId: String, _ headers: ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Team.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/team/members"
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reception/team/members"
        \.userId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reception/team/members"
        \.userId
        HTTP.Header.record(ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.Role

        public init(role: ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.Role) {
            self.role = role
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update.Role {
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

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case other(String)
    }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders {
    public static var names: [String] { ["xi-workspace-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xiWorkspaceId: values.xiWorkspaceId)
    }

    public var values: Values { .init(xiWorkspaceId: xiWorkspaceId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts5.V1.Reception.Team.Members.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("xi-workspace-id")
        public var xiWorkspaceId: String

        public init(xiWorkspaceId: String) {
            self.xiWorkspaceId = xiWorkspaceId
        }
    }
}
