public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            var apiKeys: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys { get }
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceServiceAccountListResponseModel
            func create(_ request: ElevenLabsContracts4.V1.ServiceAccounts.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateServiceAccountResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts: HTTP.Interface {}

extension ElevenLabsContracts4.V1.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/service-accounts"
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/service-accounts"
        HTTP.Body.json(ElevenLabsContracts4.V1.ServiceAccounts.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultSharingGroups: [ElevenLabs.DefaultSharingGroupConfig]?

        public init(name: String, defaultSharingGroups: [ElevenLabs.DefaultSharingGroupConfig]? = nil) {
            self.name = name
            self.defaultSharingGroups = defaultSharingGroups
        }
    }
}
