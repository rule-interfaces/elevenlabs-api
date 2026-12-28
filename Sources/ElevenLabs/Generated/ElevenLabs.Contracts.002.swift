public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai {
    public struct Tools: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var tools: ElevenLabs.Path.V1.Convai.Tools { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Tools {
    public func list(
        search: String? = nil,
        pageSize: Int64? = nil,
        showOnlyOwnedDocuments: Bool? = nil,
        createdByUserId: String? = nil,
        types: [ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.Types]? = nil,
        sortDirection: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortDirection? = nil,
        sortBy: ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery.SortBy? = nil,
        usedByAgentId: String? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolsResponseModel {
        try await self.contract.v1.convai.tools.list(
            ElevenLabsContracts2.V1.Convai.Tools.Request.ListQuery(
                search: search,
                pageSize: pageSize,
                showOnlyOwnedDocuments: showOnlyOwnedDocuments,
                createdByUserId: createdByUserId,
                types: types,
                sortDirection: sortDirection,
                sortBy: sortBy,
                usedByAgentId: usedByAgentId,
                cursor: cursor
            )
        )
    }

    public func create(
        toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Create.ToolConfig,
        responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel {
        try await self.contract.v1.convai.tools.create(ElevenLabsContracts2.V1.Convai.Tools.Request.Create(toolConfig: toolConfig, responseMocks: responseMocks))
    }
}
