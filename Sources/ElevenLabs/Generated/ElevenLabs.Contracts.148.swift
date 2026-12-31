public import Coder
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import IETF_RFC_3986

extension ElevenLabs.Path.V1.Reception.KnowledgeSources {
    public struct Urls: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.KnowledgeSources {
    public var urls: ElevenLabs.Path.V1.Reception.KnowledgeSources.Urls { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.KnowledgeSources.Urls {
    public func create(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, xiWorkspaceId: String, crawlEntireSite: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionKnowledgeSource {
        try await self.contract.v1.reception.knowledgeSources.urls.create(
            ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.Create(url: url, crawlEntireSite: crawlEntireSite)
        )
    }
}
