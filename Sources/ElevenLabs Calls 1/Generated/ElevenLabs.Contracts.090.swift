public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Render {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let language: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Render {
    public func callAsFunction(_ language: String) -> ElevenLabs.Path.V1.Dubbing.ResourceStep.Render.Item { .init(contract: contract, dubbingId: dubbingId, language: language) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Render.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        renderType: ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.RenderType,
        normalizeVolume: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingRenderResponseModel {
        try await self.contract.v1.dubbing.resource.render.create(
            dubbingId: self.dubbingId,
            language: self.language,
            ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create(renderType: renderType, normalizeVolume: normalizeVolume)
        )
    }
}
