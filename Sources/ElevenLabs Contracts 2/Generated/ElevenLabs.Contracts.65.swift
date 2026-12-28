public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentsListResponse
            func create(_ request: ElevenLabsContracts2.V1.Convai.Environments.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentResponse
            func delete(environment: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Environments: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/environments"
    }
}

extension ElevenLabsContracts2.V1.Convai.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/environments"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Environments.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Environments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/environments"
        \.environment
    }
}

extension ElevenLabsContracts2.V1.Convai.Environments {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
