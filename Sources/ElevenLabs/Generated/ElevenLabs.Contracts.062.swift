public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct ChunkingOverride: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var chunkingOverride: ElevenLabs.Path.V1.Convai.Documentation.ChunkingOverride { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.ChunkingOverride {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetDocumentChunkingOverrideResponseModel {
        try await self.contract.v1.convai.knowledgeBase.chunkingOverride.get(documentationId: self.documentationId)
    }

    public func update(chunkingOverride: ElevenLabs.ChunkingOverrideRequestModel? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateDocumentChunkingOverrideResponseModel {
        try await self.contract.v1.convai.knowledgeBase.chunkingOverride.update(
            documentationId: self.documentationId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.ChunkingOverride.Request.Update(chunkingOverride: chunkingOverride)
        )
    }
}
