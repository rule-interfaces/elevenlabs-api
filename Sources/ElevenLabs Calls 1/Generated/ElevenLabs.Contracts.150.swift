import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Exotel {
    public struct OutboundCall: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Exotel {
    public var outboundCall: ElevenLabs.Path.V1.Convai.Exotel.OutboundCall { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Exotel.OutboundCall {
    public func create(
        agentId: String,
        agentPhoneNumberId: String,
        toNumber: String,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil,
        telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ExotelOutboundCallResponse {
        try await self.contract.v1.convai.exotel.outboundCall.create(
            ElevenLabsContracts1.V1.Convai.Exotel.OutboundCall.Request.Create(
                agentId: agentId,
                agentPhoneNumberId: agentPhoneNumberId,
                toNumber: toNumber,
                conversationInitiationClientData: conversationInitiationClientData,
                telephonyCallConfig: telephonyCallConfig
            )
        )
    }
}
