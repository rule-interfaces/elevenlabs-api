public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(_ query: ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request.CreateQuery) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspaces/api-keys/disable"
        HTTP.Query.form(ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request.CreateQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var apiKeyName: String

        public init(apiKeyName: String) {
            self.apiKeyName = apiKeyName
        }
    }
}
