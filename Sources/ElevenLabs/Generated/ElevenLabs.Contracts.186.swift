public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Product {
    public struct Stock: Sendable {
        package let contract: ElevenLabsContracts.API
        package let productId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Product {
    public var stock: ElevenLabs.Path.V1.Reception.Product.Stock { .init(contract: contract, productId: productId) }
}

extension ElevenLabs.Path.V1.Reception.Product.Stock {
    public func update(
        _ headers: ElevenLabsContracts5.V1.Reception.Products.Stock.Request.UpdateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Products.Stock.Request.Update
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.stock.update(productId: self.productId, headers, request)
    }
}
