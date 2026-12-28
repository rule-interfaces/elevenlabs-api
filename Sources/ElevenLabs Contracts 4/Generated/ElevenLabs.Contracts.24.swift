public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var remove: ElevenLabsContracts4.V1.Workspace.Groups.Members.Remove { get }
            func callAsFunction(
                groupId: String,
                _ request: ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues.CallAsFunction
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddWorkspaceGroupMemberResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/groups"
        \.groupId
        "members"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues.CallAsFunction.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members {
    public enum RequestValues {}
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Members.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
