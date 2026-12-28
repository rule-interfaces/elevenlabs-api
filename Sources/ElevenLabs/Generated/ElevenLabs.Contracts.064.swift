public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct RagIndex: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var ragIndex: ElevenLabs.Path.V1.Convai.Documentation.RagIndex { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.RagIndex {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexesResponseModel {
        try await self.contract.v1.convai.knowledgeBase.ragIndex.get(documentationId: self.documentationId)
    }

    public func create(model: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId.Model) async throws(ElevenLabs.Failure) -> ElevenLabs.RAGDocumentIndexResponseModel {
        try await self.contract.v1.convai.knowledgeBase.ragIndex.create(
            documentationId: self.documentationId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateDocumentationId(model: model)
        )
    }
}
