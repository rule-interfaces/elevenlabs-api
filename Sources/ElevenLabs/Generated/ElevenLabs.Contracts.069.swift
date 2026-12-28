public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct Chunks: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var chunks: ElevenLabs.Path.V1.Convai.Documentation.Chunks { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.Chunks {
    public func list(
        embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery.EmbeddingModel,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseDocumentChunksResponseModel {
        try await self.contract.v1.convai.knowledgeBase.chunks.list(
            documentationId: self.documentationId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunks.Request.ListQuery(embeddingModel: embeddingModel, pageSize: pageSize, cursor: cursor)
        )
    }
}
