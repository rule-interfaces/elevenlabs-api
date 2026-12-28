public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct RagIndexStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
        package let ragIndexId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public func ragIndex(_ ragIndexId: String) -> ElevenLabs.Path.V1.Convai.Documentation.RagIndexStep { .init(contract: contract, documentationId: documentationId, ragIndexId: ragIndexId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.RagIndexStep {
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexResponseModel {
        try await self.contract.v1.convai.knowledgeBase.ragIndex.delete(documentationId: self.documentationId, ragIndexId: self.ragIndexId)
    }
}
