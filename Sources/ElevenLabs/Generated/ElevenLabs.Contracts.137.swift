public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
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
    public func list(xiWorkspaceId: String, group: String? = nil, isActive: Bool? = nil) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionProduct] {
        try await self.contract.v1.reception.products.list(
            ElevenLabsContracts5.V1.Reception.Products.Request.ListQuery(group: group, isActive: isActive),
            ElevenLabsContracts5.V1.Reception.Products.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }

    public func create(
        name: String,
        xiWorkspaceId: String,
        pricingMode: ElevenLabsContracts5.V1.Reception.Products.Request.Create.PricingMode? = nil,
        intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        description: String? = nil,
        price: Double? = nil,
        isActive: Bool? = nil,
        orderable: Bool? = nil,
        allowedFulfillmentTypes: [ElevenLabsContracts5.V1.Reception.Products.Request.Create.AllowedFulfillmentTypes]? = nil,
        locationIds: [String]? = nil,
        trackQuantity: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionProduct {
        try await self.contract.v1.reception.products.create(
            ElevenLabsContracts5.V1.Reception.Products.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Products.Request.Create(
                name: name,
                pricingMode: pricingMode,
                intakeQuestions: intakeQuestions,
                groups: groups,
                ungroupedRank: ungroupedRank,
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
}
