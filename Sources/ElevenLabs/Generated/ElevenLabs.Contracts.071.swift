public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct ChunkStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
        package let chunkId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public func chunk(_ chunkId: String) -> ElevenLabs.Path.V1.Convai.Documentation.ChunkStep { .init(contract: contract, documentationId: documentationId, chunkId: chunkId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.ChunkStep {
    public func get(
        embeddingModel: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery.EmbeddingModel? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseDocumentChunkResponseModel {
        try await self.contract.v1.convai.knowledgeBase.chunk.get(
            documentationId: self.documentationId,
            chunkId: self.chunkId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Chunk.Request.GetQuery(embeddingModel: embeddingModel)
        )
    }
}
