public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Productions.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Languages: Languages.Interface, Sendable {
        public protocol Interface {
            func list(orderItemKind: String) async throws(ElevenLabs.Failure) -> ElevenLabs.LanguagesResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Languages: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Productions.Orders.Languages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/productions/orders/languages"
        \.orderItemKind
    }
}
