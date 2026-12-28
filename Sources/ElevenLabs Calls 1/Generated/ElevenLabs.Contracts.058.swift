public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Studio {
    public struct Podcasts: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Studio {
    public var podcasts: ElevenLabs.Path.V1.Studio.Podcasts { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Studio.Podcasts {
    public func create(
        _ headers: ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders,
        _ request: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PodcastProjectResponseModel {
        try await self.contract.v1.studio.podcasts.create(headers, request)
    }
}
