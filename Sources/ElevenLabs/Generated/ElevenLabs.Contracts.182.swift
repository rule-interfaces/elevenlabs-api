public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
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
        xiWorkspaceId: String,
        pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Replace.PricingMode? = nil,
        intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        name: String? = nil,
        description: String? = nil,
        price: Double? = nil,
        isActive: Bool? = nil,
        orderable: Bool? = nil,
        allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Replace.AllowedFulfillmentTypes]? = nil,
        locationIds: [String]? = nil,
        trackQuantity: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.replace(
            productId: self.productId,
            ElevenLabsContracts5.V1.Reception.Products.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Products.Request.Replace(
                pricingMode: pricingMode,
                intakeQuestions: intakeQuestions,
                groups: groups,
                ungroupedRank: ungroupedRank,
                name: name,
                description: description,
                price: price,
                isActive: isActive,
                orderable: orderable,
                allowedFulfillmentTypes: allowedFulfillmentTypes,
                locationIds: locationIds,
                trackQuantity: trackQuantity
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.products.delete(productId: self.productId, ElevenLabsContracts5.V1.Reception.Products.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
