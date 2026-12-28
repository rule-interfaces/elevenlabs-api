public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ThirdPartyDisabling: ThirdPartyDisabling.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request.Create) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspaces/api-keys/third-party-disabling"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var thirdPartyDisableAllowed: Bool?

        public init(thirdPartyDisableAllowed: Bool? = nil) {
            self.thirdPartyDisableAllowed = thirdPartyDisableAllowed
        }
    }
}
