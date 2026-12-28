public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Reception.KnowledgeSources {
    public struct Urls: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.KnowledgeSources {
    public var urls: ElevenLabs.Path.V1.Reception.KnowledgeSources.Urls { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.KnowledgeSources.Urls {
    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.KnowledgeSources.Urls.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionKnowledgeSource {
        try await self.contract.v1.reception.knowledgeSources.urls.create(headers, request)
    }
}
