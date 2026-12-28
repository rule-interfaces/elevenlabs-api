public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Productions.Order {
    public struct Deliverables: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
    }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public var deliverables: ElevenLabs.Path.V1.Productions.Order.Deliverables { .init(contract: contract, orderId: orderId) }
}

extension ElevenLabs.Path.V1.Productions.Order.Deliverables {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.OrderDeliverablesResponse { try await self.contract.v1.productions.orders.deliverables.list(orderId: self.orderId) }
}
