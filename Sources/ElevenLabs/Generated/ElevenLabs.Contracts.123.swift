public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Productions.Order {
    public struct MediaStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
        package let mediaId: String
    }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public func media(_ mediaId: String) -> ElevenLabs.Path.V1.Productions.Order.MediaStep { .init(contract: contract, orderId: orderId, mediaId: mediaId) }
}

extension ElevenLabs.Path.V1.Productions.Order.MediaStep {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.OrderMediaResponse { try await self.contract.v1.productions.orders.media.get(orderId: self.orderId, mediaId: self.mediaId) }
}
