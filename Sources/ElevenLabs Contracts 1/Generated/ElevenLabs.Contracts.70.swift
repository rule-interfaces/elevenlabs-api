public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FindByIdentity: FindByIdentity.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.FindAgentsUserByIdentityResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Users.FindByIdentity: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/users/find-by-identity"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Users.FindByIdentity {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var namespace: String?

        public init(value: String, namespace: String? = nil) {
            self.value = value
            self.namespace = namespace
        }
    }
}
