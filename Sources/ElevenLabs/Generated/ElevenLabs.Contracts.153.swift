public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct Workspaces: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var workspaces: ElevenLabs.Path.V1.Reception.Reseller.Workspaces { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        search: String? = nil,
        sort: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery.Sort? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspacesResponse {
        try await self.contract.v1.reception.reseller.workspaces.list(
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.ListQuery(cursor: cursor, pageSize: pageSize, search: search, sort: sort)
        )
    }

    public func create(
        businessName: String,
        vertical: ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create.Vertical? = nil,
        businessCountry: String? = nil,
        language: String? = nil,
        templateId: String? = nil,
        chargeCustomer: Bool? = nil,
        subscription: ElevenLabs.ProvisionResellerWorkspaceSubscription? = nil,
        phoneNumber: String? = nil,
        members: [ElevenLabs.TeamInviteRequest]? = nil,
        completeOnboarding: Bool? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ProvisionResellerWorkspaceResponse {
        try await self.contract.v1.reception.reseller.workspaces.create(
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Request.Create(
                businessName: businessName,
                vertical: vertical,
                businessCountry: businessCountry,
                language: language,
                templateId: templateId,
                chargeCustomer: chargeCustomer,
                subscription: subscription,
                phoneNumber: phoneNumber,
                members: members,
                completeOnboarding: completeOnboarding,
                metadata: metadata,
                idempotencyKey: idempotencyKey
            )
        )
    }
}
