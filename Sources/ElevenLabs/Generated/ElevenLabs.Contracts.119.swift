public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Productions {
    public struct Order: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
    }
}

extension ElevenLabs.Path.V1.Productions {
    public func order(_ orderId: String) -> ElevenLabs.Path.V1.Productions.Order { .init(contract: contract, orderId: orderId) }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.OrderResponse { try await self.contract.v1.productions.orders.get(orderId: self.orderId) }

    public func update(request: ElevenLabs.UpdateOrderRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateOrderResponse {
        try await self.contract.v1.productions.orders.update(orderId: self.orderId, ElevenLabsContracts4.V1.Productions.Orders.Request.Update(request: request))
    }

    public func submit() async throws(ElevenLabs.Failure) -> ElevenLabs.SubmitOrderResponse { try await self.contract.v1.productions.orders.submit(orderId: self.orderId) }
}
