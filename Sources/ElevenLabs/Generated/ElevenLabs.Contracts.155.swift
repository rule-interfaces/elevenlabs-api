public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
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
        language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.Language? = nil,
        detailsTable: [ElevenLabs.BookingDetailRow]? = nil,
        subject: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Subject]? = nil,
        heading: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Heading]? = nil,
        greeting: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Greeting]? = nil,
        intro: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Intro]? = nil,
        body: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Body]? = nil,
        ctaLabel: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.CtaLabel]? = nil,
        closing: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Closing]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse {
        try await self.contract.v1.reception.reseller.welcomeEmail.replace(
            ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery(language: language),
            ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace(
                detailsTable: detailsTable,
                subject: subject,
                heading: heading,
                greeting: greeting,
                intro: intro,
                body: body,
                ctaLabel: ctaLabel,
                closing: closing
            )
        )
    }
}
