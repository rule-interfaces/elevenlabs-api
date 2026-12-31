public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Service: Sendable {
        package let contract: ElevenLabsContracts.API
        package let serviceId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func service(_ serviceId: String) -> ElevenLabs.Path.V1.Reception.Service { .init(contract: contract, serviceId: serviceId) }
}

extension ElevenLabs.Path.V1.Reception.Service {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService {
        try await self.contract.v1.reception.services.get(serviceId: self.serviceId, ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        xiWorkspaceId: String,
        pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.PricingMode? = nil,
        intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        name: String? = nil,
        description: String? = nil,
        variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
        kind: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.Kind? = nil,
        bufferMinutes: Int64? = nil,
        serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.Replace.ServiceLocation? = nil,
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
        promotions: [ElevenLabs.ReceptionServicePromotion]? = nil,
        durationMinutes: Int64? = nil,
        price: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse {
        try await self.contract.v1.reception.services.replace(
            serviceId: self.serviceId,
            ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Services.Request.Replace(
                pricingMode: pricingMode,
                intakeQuestions: intakeQuestions,
                groups: groups,
                ungroupedRank: ungroupedRank,
                name: name,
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
                promotions: promotions,
                durationMinutes: durationMinutes,
                price: price
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.services.delete(serviceId: self.serviceId, ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func confirmUpdate(
        xiWorkspaceId: String,
        reprice: Bool? = nil,
        pricingMode: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.PricingMode? = nil,
        intakeQuestions: [ElevenLabs.ReceptionIntakeQuestion]? = nil,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        name: String? = nil,
        description: String? = nil,
        variants: [ElevenLabs.ReceptionServiceVariant]? = nil,
        kind: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.Kind? = nil,
        bufferMinutes: Int64? = nil,
        serviceLocation: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate.ServiceLocation? = nil,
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
        promotions: [ElevenLabs.ReceptionServicePromotion]? = nil,
        durationMinutes: Int64? = nil,
        price: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse {
        try await self.contract.v1.reception.services.confirmUpdate(
            serviceId: self.serviceId,
            ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateQuery(reprice: reprice),
            ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate(
                pricingMode: pricingMode,
                intakeQuestions: intakeQuestions,
                groups: groups,
                ungroupedRank: ungroupedRank,
                name: name,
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
                promotions: promotions,
                durationMinutes: durationMinutes,
                price: price
            )
        )
    }
}
