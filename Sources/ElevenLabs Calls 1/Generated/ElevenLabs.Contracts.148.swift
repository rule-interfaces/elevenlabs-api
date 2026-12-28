public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Twilio {
    public struct RegisterCall: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Twilio {
    public var registerCall: ElevenLabs.Path.V1.Convai.Twilio.RegisterCall { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Twilio.RegisterCall {
    public func create(
        agentId: String,
        fromNumber: String,
        toNumber: String,
        direction: ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create.Direction? = nil,
        conversationInitiationClientData: ElevenLabs.ConversationInitiationClientDataRequestInput? = nil
    ) async throws(ElevenLabs.Failure) -> String {
        try await self.contract.v1.convai.twilio.registerCall.create(
            ElevenLabsContracts1.V1.Convai.Twilio.RegisterCall.Request.Create(
                agentId: agentId,
                fromNumber: fromNumber,
                toNumber: toNumber,
                direction: direction,
                conversationInitiationClientData: conversationInitiationClientData
            )
        )
    }
}
