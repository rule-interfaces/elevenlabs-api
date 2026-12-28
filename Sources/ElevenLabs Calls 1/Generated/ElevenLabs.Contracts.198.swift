public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct AgentTesting: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var agentTesting: ElevenLabs.Path.V1.Convai.AgentTesting { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        search: String? = nil,
        parentFolderId: String? = nil,
        types: [ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.Types]? = nil,
        includeFolders: Bool? = nil,
        sortMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SortMode? = nil,
        sharingMode: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery.SharingMode? = nil,
        createdByUserId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestsPageResponseModel {
        try await self.contract.v1.convai.agentTesting.list(
            ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ListQuery(
                cursor: cursor,
                pageSize: pageSize,
                search: search,
                parentFolderId: parentFolderId,
                types: types,
                includeFolders: includeFolders,
                sortMode: sortMode,
                sharingMode: sharingMode,
                createdByUserId: createdByUserId
            )
        )
    }
}
