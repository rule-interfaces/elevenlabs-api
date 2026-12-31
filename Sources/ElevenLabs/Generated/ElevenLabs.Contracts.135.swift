public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Services: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var services: ElevenLabs.Path.V1.Reception.Services { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Services {
    public func list(
        xiWorkspaceId: String,
        staffId: String? = nil,
        assetId: String? = nil,
        isActive: Bool? = nil,
        kind: ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery.Kind? = nil
    ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionService] {
        try await self.contract.v1.reception.services.list(
            ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery(staffId: staffId, assetId: assetId, isActive: isActive, kind: kind),
            ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }

    public func create(
        name: String,
        xiWorkspaceId: String,
        pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Create.PricingMode? = nil,
        intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        description: String? = nil,
        variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
        kind: ElevenLabsContracts5.V1.Reception.Services.Request.Create.Kind? = nil,
        bufferMinutes: Int64? = nil,
        serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Create.ServiceLocation? = nil,
        addOns: [ElevenLabs.ReceptionAddOn]? = nil,
        maxParticipants: Int64? = nil,
        capacity: Int64? = nil,
        isActive: Bool? = nil,
        anyStaffMember: Bool? = nil,
        staffIds: [String]? = nil,
        assetIds: [String]? = nil,
        advanceBookingMinutes: Int64? = nil,
        locationIds: [String]? = nil,
        displayOnBookingPage: Bool? = nil,
        travelMinutes: Int64? = nil,
        travelBefore: Bool? = nil,
        travelAfter: Bool? = nil,
        promotions: [ElevenLabs.ReceptionServicePromotion]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService {
        try await self.contract.v1.reception.services.create(
            ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Services.Request.Create(
                name: name,
                pricingMode: pricingMode,
                intakeQuestions: intakeQuestions,
                groups: groups,
                ungroupedRank: ungroupedRank,
                description: description,
                variants: variants,
                kind: kind,
                bufferMinutes: bufferMinutes,
                serviceLocation: serviceLocation,
                addOns: addOns,
                maxParticipants: maxParticipants,
                capacity: capacity,
                isActive: isActive,
                anyStaffMember: anyStaffMember,
                staffIds: staffIds,
                assetIds: assetIds,
                advanceBookingMinutes: advanceBookingMinutes,
                locationIds: locationIds,
                displayOnBookingPage: displayOnBookingPage,
                travelMinutes: travelMinutes,
                travelBefore: travelBefore,
                travelAfter: travelAfter,
                promotions: promotions
            )
        )
    }
}
