public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Productions.Order {
    public struct Items: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
    }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public var items: ElevenLabs.Path.V1.Productions.Order.Items { .init(contract: contract, orderId: orderId) }
}

extension ElevenLabs.Path.V1.Productions.Order.Items {
    public func create(request: ElevenLabs.UpsertOrderItemRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.UpsertOrderItemResponse {
        try await self.contract.v1.productions.orders.items.create(orderId: self.orderId, ElevenLabsContracts4.V1.Productions.Orders.Items.Request.Create(request: request))
    }
}
