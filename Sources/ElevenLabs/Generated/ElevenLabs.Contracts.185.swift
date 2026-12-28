public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Product: Sendable {
        package let contract: ElevenLabsContracts.API
        package let productId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func product(_ productId: String) -> ElevenLabs.Path.V1.Reception.Product { .init(contract: contract, productId: productId) }
}

extension ElevenLabs.Path.V1.Reception.Product {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.get(productId: self.productId, ElevenLabsContracts5.V1.Reception.Products.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Products.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.replace(productId: self.productId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.products.delete(productId: self.productId, ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
