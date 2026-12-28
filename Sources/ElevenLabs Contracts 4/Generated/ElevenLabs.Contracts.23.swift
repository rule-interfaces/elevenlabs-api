public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace.Groups.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(
                groupId: String,
                _ request: ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceGroupMemberResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/groups"
        \.groupId
        "members/remove"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
