public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct BulkDelete: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var bulkDelete: ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkDelete { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.BulkDelete {
    public func create(documentIds: [String], force: Bool? = nil) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Reply.Create] {
        try await self.contract.v1.convai.knowledgeBase.bulkDelete.create(ElevenLabsContracts2.V1.Convai.KnowledgeBase.BulkDelete.Request.Create(documentIds: documentIds, force: force))
    }
}
