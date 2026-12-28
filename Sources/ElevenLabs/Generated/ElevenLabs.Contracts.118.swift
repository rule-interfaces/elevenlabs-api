public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Productions.Orders {
    public struct OrderItemKind: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderItemKind: String
    }
}

extension ElevenLabs.Path.V1.Productions.Orders {
    public func orderItemKind(_ orderItemKind: String) -> ElevenLabs.Path.V1.Productions.Orders.OrderItemKind { .init(contract: contract, orderItemKind: orderItemKind) }
}

extension ElevenLabs.Path.V1.Productions.Orders.OrderItemKind {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.LanguagesResponse { try await self.contract.v1.productions.orders.languages.list(orderItemKind: self.orderItemKind) }
}
