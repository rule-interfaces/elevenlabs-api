public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Productions.Order {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
        package let itemId: String
    }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public func item(_ itemId: String) -> ElevenLabs.Path.V1.Productions.Order.Item { .init(contract: contract, orderId: orderId, itemId: itemId) }
}

extension ElevenLabs.Path.V1.Productions.Order.Item {
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.RemoveOrderItemResponse {
        try await self.contract.v1.productions.orders.items.delete(orderId: self.orderId, itemId: self.itemId)
    }
}
