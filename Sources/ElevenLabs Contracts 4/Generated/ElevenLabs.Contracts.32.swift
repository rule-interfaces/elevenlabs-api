public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Workspace.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func redeliver(webhookId: String, deliveryId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.WebhookSendResultResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Webhooks.Deliveries.Redeliver: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/webhooks"
        \.webhookId
        "deliveries"
        \.deliveryId
        "redeliver"
    }
}
