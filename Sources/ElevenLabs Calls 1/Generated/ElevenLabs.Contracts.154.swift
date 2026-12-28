public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct Agents: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var agents: ElevenLabs.Path.V1.Convai.Agents { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Agents {
    public func list(
        pageSize: Int64? = nil,
        search: String? = nil,
        archived: Bool? = nil,
        showOnlyOwnedAgents: Bool? = nil,
        createdByUserId: String? = nil,
        tags: [String]? = nil,
        sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortDirection? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery.SortBy? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentsPageResponseModel {
        try await self.contract.v1.convai.agents.list(
            ElevenLabsContracts1.V1.Convai.Agents.Request.ListQuery(
                pageSize: pageSize,
                search: search,
                archived: archived,
                showOnlyOwnedAgents: showOnlyOwnedAgents,
                createdByUserId: createdByUserId,
                tags: tags,
                sortDirection: sortDirection,
                sortBy: sortBy,
                cursor: cursor
            )
        )
    }
}
