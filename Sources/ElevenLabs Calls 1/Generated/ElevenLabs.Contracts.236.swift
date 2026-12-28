import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct BulkMove: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var bulkMove: ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkMove { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkMove {
    public func create(documentIds: [String], moveTo: String? = nil) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.convai.knowledgeBase.bulkMove.create(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkMove.Request.Create(documentIds: documentIds, moveTo: moveTo))
    }
}
