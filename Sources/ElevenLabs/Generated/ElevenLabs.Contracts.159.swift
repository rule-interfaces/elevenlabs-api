public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail {
    public struct Reset: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail {
    public var reset: ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail.Reset { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.WelcomeEmail.Reset {
    public func create(
        language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery.Language? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse {
        try await self.contract.v1.reception.reseller.welcomeEmail.reset.create(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset.Request.CreateQuery(language: language))
    }
}
