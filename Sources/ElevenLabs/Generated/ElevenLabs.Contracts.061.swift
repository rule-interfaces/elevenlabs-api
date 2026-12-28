public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct Documentation: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func documentation(_ documentationId: String) -> ElevenLabs.Path.V1.Convai.Documentation { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public func get(agentId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Get {
        try await self.contract.v1.convai.knowledgeBase.get(documentationId: self.documentationId, ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.GetQuery(agentId: agentId))
    }

    public func update(
        name: String? = nil,
        content: String? = nil,
        enableAutoSync: Bool? = nil,
        autoRemove: Bool? = nil,
        minimumFrequencyDays: Int64? = nil,
        tightenOnly: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Update {
        try await self.contract.v1.convai.knowledgeBase.update(
            documentationId: self.documentationId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.Update(
                name: name,
                content: content,
                enableAutoSync: enableAutoSync,
                autoRemove: autoRemove,
                minimumFrequencyDays: minimumFrequencyDays,
                tightenOnly: tightenOnly
            )
        )
    }

    public func delete(force: Bool? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.knowledgeBase.delete(documentationId: self.documentationId, ElevenLabsContracts2.V1.Convai.KnowledgeBase.Request.DeleteQuery(force: force))
    }

    public func refresh() async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.Reply.Refresh {
        try await self.contract.v1.convai.knowledgeBase.refresh(documentationId: self.documentationId)
    }
}
