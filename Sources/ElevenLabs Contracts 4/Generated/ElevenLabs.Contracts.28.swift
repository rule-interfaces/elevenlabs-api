public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            var add: ElevenLabsContracts4.V1.Workspace.Invites.Add { get }
            var addBulk: ElevenLabsContracts4.V1.Workspace.Invites.AddBulk { get }
            func delete(_ request: ElevenLabsContracts4.V1.Workspace.Invites.Request.Delete) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteWorkspaceInviteResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Invites: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/workspace/invites"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Invites.Request.Delete.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Invites {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
