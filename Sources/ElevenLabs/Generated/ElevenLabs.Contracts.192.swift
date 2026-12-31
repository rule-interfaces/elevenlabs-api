public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Agent {
    public struct Conversations: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Agent {
    public var conversations: ElevenLabs.Path.V1.Reception.Agent.Conversations { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Reception.Agent.Conversations {
    public func list(
        xiWorkspaceId: String,
        cursor: String? = nil,
        pageSize: Int64? = nil,
        callStartAfterUnix: Int64? = nil,
        callStartBeforeUnix: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionConversationsPage {
        try await self.contract.v1.reception.customerFacingAgents.conversations.list(
            agentId: self.agentId,
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListQuery(
                cursor: cursor,
                pageSize: pageSize,
                callStartAfterUnix: callStartAfterUnix,
                callStartBeforeUnix: callStartBeforeUnix
            ),
            ElevenLabsContracts5.V1.Reception.CustomerFacingAgents.Conversations.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }
}
