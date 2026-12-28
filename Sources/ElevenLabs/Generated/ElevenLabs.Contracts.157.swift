public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct EmailBranding: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var emailBranding: ElevenLabs.Path.V1.Reception.Reseller.EmailBranding { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.EmailBranding {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerEmailBranding { try await self.contract.v1.reception.reseller.emailBranding.get() }

    public func replace(
        brandColor: String? = nil,
        buttonTextColor: String? = nil,
        language: ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace.Language? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerEmailBranding {
        try await self.contract.v1.reception.reseller.emailBranding.replace(
            ElevenLabsContracts5.V1.Reception.Reseller.EmailBranding.Request.Replace(brandColor: brandColor, buttonTextColor: buttonTextColor, language: language)
        )
    }
}
