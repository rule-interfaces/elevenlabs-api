public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception.Product.Stock {
    public struct Adjust: Sendable {
        package let contract: ElevenLabsContracts.API
        package let productId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Product.Stock {
    public var adjust: ElevenLabs.Path.V1.Reception.Product.Stock.Adjust { .init(contract: contract, productId: productId) }
}

extension ElevenLabs.Path.V1.Reception.Product.Stock.Adjust {
    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.stock.adjust.create(productId: self.productId, headers, request)
    }
}
