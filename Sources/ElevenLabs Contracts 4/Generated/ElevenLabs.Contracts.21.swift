public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts4.V1.Workspace.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Workspace.Groups.Search.Request.ListQuery) async throws(ElevenLabs.Failure) -> [ElevenLabs.WorkspaceGroupByNameResponseModel]
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Search: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Groups.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/groups/search"
        HTTP.Query.form(ElevenLabsContracts4.V1.Workspace.Groups.Search.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Search {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Groups.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
