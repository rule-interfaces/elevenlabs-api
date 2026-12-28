public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Products: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var products: ElevenLabs.Path.V1.Reception.Products { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Products {
    public func list(
        _ query: ElevenLabsContracts5.V1.Reception.Products.Request.ListQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders
    ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionProduct] {
        try await self.contract.v1.reception.products.list(query, headers)
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Products.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.create(headers, request)
    }
}
