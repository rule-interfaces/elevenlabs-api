public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Whatsapp {
    public struct OutboundMessage: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Whatsapp {
    public var outboundMessage: ElevenLabs.Path.V1.Convai.Whatsapp.OutboundMessage { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Whatsapp.OutboundMessage {
    public func create(
        whatsappPhoneNumberId: String,
        whatsappUserId: String,
        templateName: String,
        templateLanguageCode: String,
        templateParams: [ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create.TemplateParams],
        agentId: String,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WhatsAppOutboundMessageResponse {
        try await self.contract.v1.convai.whatsapp.outboundMessage.create(
            ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundMessage.Request.Create(
                whatsappPhoneNumberId: whatsappPhoneNumberId,
                whatsappUserId: whatsappUserId,
                templateName: templateName,
                templateLanguageCode: templateLanguageCode,
                templateParams: templateParams,
                agentId: agentId,
                conversationInitiationClientData: conversationInitiationClientData
            )
        )
    }
}
