public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Document: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func document(_ documentId: String) -> ElevenLabs.Path.V1.Convai.Document { .init(contract: contract, documentId: documentId) }
}

extension ElevenLabs.Path.V1.Convai.Document {
    public func move(moveTo: String? = nil) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.convai.knowledgeBase.move(documentId: self.documentId, ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Move(moveTo: moveTo))
    }
}
