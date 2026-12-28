public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Topics: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var topics: ElevenLabs.Path.V1.Convai.Agents.Item.Topics { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Topics {
    public func list(
        pageSize: Int64? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortBy? = nil,
        sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortDirection? = nil,
        fromUnixSecs: Int64? = nil,
        toUnixSecs: Int64? = nil,
        includeEvaluationCriteria: Bool? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTopicsResponseModel {
        try await self.contract.v1.convai.agents.topics.list(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery(
                pageSize: pageSize,
                sortBy: sortBy,
                sortDirection: sortDirection,
                fromUnixSecs: fromUnixSecs,
                toUnixSecs: toUnixSecs,
                includeEvaluationCriteria: includeEvaluationCriteria,
                cursor: cursor
            )
        )
    }
}
