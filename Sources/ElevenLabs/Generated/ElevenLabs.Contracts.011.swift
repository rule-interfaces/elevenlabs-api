public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.SipTrunk {
    public struct OutboundCall: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.SipTrunk {
    public var outboundCall: ElevenLabs.Path.V1.Convai.SipTrunk.OutboundCall { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.SipTrunk.OutboundCall {
    public func create(
        agentId: String,
        agentPhoneNumberId: String,
        toNumber: String,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil,
        telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil,
        async: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.SIPTrunkOutboundCallResponse {
        try await self.contract.v1.convai.sipTrunk.outboundCall.create(
            ElevenLabsContracts2.V1.Convai.SipTrunk.OutboundCall.Request.Create(
                agentId: agentId,
                agentPhoneNumberId: agentPhoneNumberId,
                toNumber: toNumber,
                conversationInitiationClientData: conversationInitiationClientData,
                telephonyCallConfig: telephonyCallConfig,
                async: async
            )
        )
    }
}
