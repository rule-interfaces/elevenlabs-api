public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Productions.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliverables: Deliverables.Interface, Sendable {
        public protocol Interface {
            func list(orderId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.OrderDeliverablesResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Deliverables: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Productions.Orders.Deliverables.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/productions/orders/languages/{}")
        "v1/productions/orders"
        \.orderId
        "deliverables"
    }
}
