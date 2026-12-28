public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Productions.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(orderId: String, _ request: ElevenLabsContracts4.V1.Productions.Orders.Items.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.UpsertOrderItemResponse
            func delete(orderId: String, itemId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.RemoveOrderItemResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Items: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Productions.Orders.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/productions/orders"
        \.orderId
        "items"
        HTTP.Body.json(ElevenLabsContracts4.V1.Productions.Orders.Items.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/productions/orders"
        \.orderId
        "items"
        \.itemId
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Items {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Productions.Orders.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var request: ElevenLabs.UpsertOrderItemRequest

        public init(request: ElevenLabs.UpsertOrderItemRequest) {
            self.request = request
        }
    }
}
