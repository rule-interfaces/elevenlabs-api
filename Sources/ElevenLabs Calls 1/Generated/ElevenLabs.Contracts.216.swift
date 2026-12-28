public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs.Path.V1.Convai.PhoneNumbers {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let phoneNumberId: String
    }
}

extension ElevenLabs.Path.V1.Convai.PhoneNumbers {
    public func callAsFunction(_ phoneNumberId: String) -> ElevenLabs.Path.V1.Convai.PhoneNumbers.Item { .init(contract: contract, phoneNumberId: phoneNumberId) }
}

extension ElevenLabs.Path.V1.Convai.PhoneNumbers.Item {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Get {
        try await self.contract.v1.convai.phoneNumbers.get(phoneNumberId: self.phoneNumberId)
    }

    public func update(
        agentId: String? = nil,
        label: String? = nil,
        inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel? = nil,
        outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel? = nil,
        livekitStack: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.LivekitStack? = nil,
        storeSipMessages: Bool? = nil,
        environment: String? = nil,
        branchId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Update {
        try await self.contract.v1.convai.phoneNumbers.update(
            phoneNumberId: self.phoneNumberId,
            ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update(
                agentId: agentId,
                label: label,
                inboundTrunkConfig: inboundTrunkConfig,
                outboundTrunkConfig: outboundTrunkConfig,
                livekitStack: livekitStack,
                storeSipMessages: storeSipMessages,
                environment: environment,
                branchId: branchId
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.phoneNumbers.delete(phoneNumberId: self.phoneNumberId) }
}
