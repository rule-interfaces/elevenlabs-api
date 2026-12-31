public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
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
        xiWorkspaceId: String,
        agentId: String? = nil,
        cursor: String? = nil,
        pageSize: Int64? = nil,
        callStartAfterUnix: Int64? = nil,
        callStartBeforeUnix: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationsPage {
        try await self.contract.v1.reception.conversations.list(
            ElevenLabsContracts5.V1.Reception.Conversations.Request.ListQuery(
                agentId: agentId,
                cursor: cursor,
                pageSize: pageSize,
                callStartAfterUnix: callStartAfterUnix,
                callStartBeforeUnix: callStartBeforeUnix
            ),
            ElevenLabsContracts5.V1.Reception.Conversations.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
