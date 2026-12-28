public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Summaries: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var summaries: ElevenLabs.Path.V1.Convai.KnowledgeBase.Summaries { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Summaries {
    public func get(documentIds: [String]) async throws(ElevenLabs.Failure) -> [String: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Reply.Get] {
        try await self.contract.v1.convai.knowledgeBase.summaries.get(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Summaries.Request.GetQuery(documentIds: documentIds))
    }
}
