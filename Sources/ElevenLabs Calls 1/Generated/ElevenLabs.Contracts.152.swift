import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Whatsapp {
    public struct OutboundCall: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Whatsapp {
    public var outboundCall: ElevenLabs.Path.V1.Convai.Whatsapp.OutboundCall { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Whatsapp.OutboundCall {
    public func create(
        whatsappPhoneNumberId: String,
        whatsappUserId: String,
        whatsappCallPermissionRequestTemplateName: String,
        whatsappCallPermissionRequestTemplateLanguageCode: String,
        agentId: String,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WhatsAppOutboundCallResponse {
        try await self.contract.v1.convai.whatsapp.outboundCall.create(
            ElevenLabsContracts1.V1.Convai.Whatsapp.OutboundCall.Request.Create(
                whatsappPhoneNumberId: whatsappPhoneNumberId,
                whatsappUserId: whatsappUserId,
                whatsappCallPermissionRequestTemplateName: whatsappCallPermissionRequestTemplateName,
                whatsappCallPermissionRequestTemplateLanguageCode: whatsappCallPermissionRequestTemplateLanguageCode,
                agentId: agentId,
                conversationInitiationClientData: conversationInitiationClientData
            )
        )
    }
}
