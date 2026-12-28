public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct RagIndex: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var ragIndex: ElevenLabs.Path.V1.Convai.KnowledgeBase.RagIndex { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.RagIndex {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.RAGIndexOverviewResponseModel { try await self.contract.v1.convai.knowledgeBase.ragIndex.get() }

    public func create(items: [ElevenLabs.GetOrCreateRAGIndexRequestModel]) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Reply.CreateRequest] {
        try await self.contract.v1.convai.knowledgeBase.ragIndex.create(ElevenLabsContracts2.V1.Convai.KnowledgeBase.RagIndex.Request.CreateRequest(items: items))
    }
}
