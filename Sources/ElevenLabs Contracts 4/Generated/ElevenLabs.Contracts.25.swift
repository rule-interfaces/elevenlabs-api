public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var search: ElevenLabsContracts4.V1.Workspace.Groups.Search { get }
            var usageLimit: ElevenLabsContracts4.V1.Workspace.Groups.UsageLimit { get }
            var members: ElevenLabsContracts4.V1.Workspace.Groups.Members { get }
            func list() async throws(ElevenLabs.Failure) -> [String: ElevenLabs.WorkspaceGroupResponseModel]
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/groups"
    }
}
