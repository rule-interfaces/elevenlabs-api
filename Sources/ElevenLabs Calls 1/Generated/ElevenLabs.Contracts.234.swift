public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Search: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var search: ElevenLabs.Path.V1.Convai.KnowledgeBase.Search { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Search {
    public func list(
        query: String,
        pageSize: Int64? = nil,
        types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.Types]? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseContentSearchResponseModel {
        try await self.contract.v1.convai.knowledgeBase.search.list(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery(query: query, pageSize: pageSize, types: types, cursor: cursor)
        )
    }
}
