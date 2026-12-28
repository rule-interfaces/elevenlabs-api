public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import JSON

extension ElevenLabs.Path.V1.Convai.WhatsappAccounts {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let phoneNumberId: String
    }
}

extension ElevenLabs.Path.V1.Convai.WhatsappAccounts {
    public func callAsFunction(_ phoneNumberId: String) -> ElevenLabs.Path.V1.Convai.WhatsappAccounts.Item { .init(contract: contract, phoneNumberId: phoneNumberId) }
}

extension ElevenLabs.Path.V1.Convai.WhatsappAccounts.Item {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetWhatsAppAccountResponse { try await self.contract.v1.convai.whatsappAccounts.get(phoneNumberId: self.phoneNumberId) }

    public func update(
        assignedAgentId: String? = nil,
        enableMessaging: Bool? = nil,
        enableAudioMessageResponse: Bool? = nil,
        enableTypingIndicator: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.whatsappAccounts.update(
            phoneNumberId: self.phoneNumberId,
            ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.Update(
                assignedAgentId: assignedAgentId,
                enableMessaging: enableMessaging,
                enableAudioMessageResponse: enableAudioMessageResponse,
                enableTypingIndicator: enableTypingIndicator
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.whatsappAccounts.delete(phoneNumberId: self.phoneNumberId) }
}
