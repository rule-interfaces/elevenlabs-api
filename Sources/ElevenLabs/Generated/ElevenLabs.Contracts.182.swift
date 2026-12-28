public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Conversations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var conversations: ElevenLabs.Path.V1.Reception.Conversations { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Conversations {
    public func list(
        _ query: ElevenLabsContracts5.V1.Reception.Conversations.Request.ListQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationsPage {
        try await self.contract.v1.reception.conversations.list(query, headers)
    }
}
