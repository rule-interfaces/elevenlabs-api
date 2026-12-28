public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception {
    public struct Source: Sendable {
        package let contract: ElevenLabsContracts.API
        package let sourceId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func source(_ sourceId: String) -> ElevenLabs.Path.V1.Reception.Source { .init(contract: contract, sourceId: sourceId) }
}

extension ElevenLabs.Path.V1.Reception.Source {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionKnowledgeSource {
        try await self.contract.v1.reception.knowledgeSources.get(sourceId: self.sourceId, ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.knowledgeSources.delete(sourceId: self.sourceId, ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
