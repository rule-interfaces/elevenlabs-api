import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Twilio {
    public struct OutboundCall: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Twilio {
    public var outboundCall: ElevenLabs.Path.V1.Convai.Twilio.OutboundCall { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Twilio.OutboundCall {
    public func create(
        agentId: String,
        agentPhoneNumberId: String,
        toNumber: String,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil,
        callRecordingEnabled: Bool? = nil,
        telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.TwilioOutboundCallResponse {
        try await self.contract.v1.convai.twilio.outboundCall.create(
            ElevenLabsContracts1.V1.Convai.Twilio.OutboundCall.Request.Create(
                agentId: agentId,
                agentPhoneNumberId: agentPhoneNumberId,
                toNumber: toNumber,
                conversationInitiationClientData: conversationInitiationClientData,
                callRecordingEnabled: callRecordingEnabled,
                telephonyCallConfig: telephonyCallConfig
            )
        )
    }
}
