public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Reception {
    public struct KnowledgeSources: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var knowledgeSources: ElevenLabs.Path.V1.Reception.KnowledgeSources { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.KnowledgeSources {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionKnowledgeSource] {
        try await self.contract.v1.reception.knowledgeSources.list(ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(file: HTTP.Body.Multipart.File, xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionKnowledgeSource {
        try await self.contract.v1.reception.knowledgeSources.create(
            ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.KnowledgeSources.Request.Create(file: file)
        )
    }
}
