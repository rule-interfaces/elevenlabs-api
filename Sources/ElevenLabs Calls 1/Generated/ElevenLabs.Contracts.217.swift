import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.PhoneNumbers.Item {
    public struct SipMessages: Sendable {
        package let contract: ElevenLabsContracts.API
        package let phoneNumberId: String
    }
}

extension ElevenLabs.Path.V1.Convai.PhoneNumbers.Item {
    public var sipMessages: ElevenLabs.Path.V1.Convai.PhoneNumbers.Item.SipMessages { .init(contract: contract, phoneNumberId: phoneNumberId) }
}

extension ElevenLabs.Path.V1.Convai.PhoneNumbers.Item.SipMessages {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSIPLogMessagesResponse {
        try await self.contract.v1.convai.phoneNumbers.sipMessages.list(
            phoneNumberId: self.phoneNumberId,
            ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
