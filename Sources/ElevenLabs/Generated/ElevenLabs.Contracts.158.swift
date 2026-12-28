public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct WelcomeEmail: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var welcomeEmail: ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail {
    public func get(language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.Language? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse {
        try await self.contract.v1.reception.reseller.welcomeEmail.get(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery(language: language))
    }

    public func replace(
        _ query: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery,
        _ request: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse {
        try await self.contract.v1.reception.reseller.welcomeEmail.replace(query, request)
    }
}
