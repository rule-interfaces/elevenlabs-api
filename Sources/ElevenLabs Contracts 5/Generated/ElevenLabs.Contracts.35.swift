public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CancelDowngrade: CancelDowngrade.Interface, Sendable {
        public protocol Interface {
            func create(workspaceId: String) async throws(ElevenLabs.Failure) -> [String: String]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Subscription.CancelDowngrade.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/workspaces"
        \.workspaceId
        "subscription/cancel-downgrade"
    }
}
