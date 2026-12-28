public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai {
    public struct PhoneNumbers: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var phoneNumbers: ElevenLabs.Path.V1.Convai.PhoneNumbers { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.PhoneNumbers {
    public func list(
        provider: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.Provider? = nil,
        agentId: String? = nil,
        branchId: String? = nil
    ) async throws(ElevenLabs.Failure) -> [ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.List] {
        try await self.contract.v1.convai.phoneNumbers.list(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery(provider: provider, agentId: agentId, branchId: branchId))
    }

    public func create(_ request: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.CreatePhoneNumberResponseModel {
        try await self.contract.v1.convai.phoneNumbers.create(request)
    }
}
