public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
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
    public func create(locationId: String, delta: Int64, xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.stock.adjust.create(
            productId: self.productId,
            ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Products.Stock.Adjust.Request.Create(locationId: locationId, delta: delta)
        )
    }
}
