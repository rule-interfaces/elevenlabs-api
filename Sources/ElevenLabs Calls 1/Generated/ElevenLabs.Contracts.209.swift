import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Conversations.Messages {
    public struct SmartSearch: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversations.Messages {
    public var smartSearch: ElevenLabs.Path.V1.Convai.Conversations.Messages.SmartSearch { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversations.Messages.SmartSearch {
    public func list(
        textQuery: String,
        agentId: String? = nil,
        branchId: String? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MessagesSearchResponse {
        try await self.contract.v1.convai.conversations.messages.smartSearch.list(
            ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request.ListQuery(textQuery: textQuery, agentId: agentId, branchId: branchId, pageSize: pageSize, cursor: cursor)
        )
    }
}
