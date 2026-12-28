public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var subscription: ElevenLabsContracts3.V1.User.Subscription { get }
            func get(_ query: ElevenLabsContracts3.V1.User.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.UserResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.User: HTTP.Interface {}

extension ElevenLabsContracts3.V1.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/user"
        HTTP.Query.form(ElevenLabsContracts3.V1.User.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.User {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includePicture: Bool?

        public init(includePicture: Bool? = nil) {
            self.includePicture = includePicture
        }
    }
}
