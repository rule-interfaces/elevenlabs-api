public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Convai {
    public struct KnowledgeBase: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var knowledgeBase: ElevenLabs.Path.V1.Convai.KnowledgeBase { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public func list(
        pageSize: Int64? = nil,
        search: String? = nil,
        showOnlyOwnedDocuments: Bool? = nil,
        createdByUserId: String? = nil,
        types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.Types]? = nil,
        parentFolderId: String? = nil,
        ancestorFolderId: String? = nil,
        foldersFirst: Bool? = nil,
        sortDirection: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortDirection? = nil,
        sortBy: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery.SortBy? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseListResponseModel {
        try await self.contract.v1.convai.knowledgeBase.list(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.ListQuery(
                pageSize: pageSize,
                search: search,
                showOnlyOwnedDocuments: showOnlyOwnedDocuments,
                createdByUserId: createdByUserId,
                types: types,
                parentFolderId: parentFolderId,
                ancestorFolderId: ancestorFolderId,
                foldersFirst: foldersFirst,
                sortDirection: sortDirection,
                sortBy: sortBy,
                cursor: cursor
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        agentId: String? = nil,
        file: HTTP.Body.Multipart.File? = nil,
        name: String? = nil,
        url: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel {
        try await self.contract.v1.convai.knowledgeBase.create(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.CreateQuery(agentId: agentId),
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Create(file: file, name: name, url: url)
        )
    }
}
