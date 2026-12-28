public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.TextToVoice {
    public struct CreatePreviews: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public var createPreviews: ElevenLabs.Path.V1.TextToVoice.CreatePreviews { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToVoice.CreatePreviews {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToVoice.CreatePreviews.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.createPreviews.create(query, request)
    }
}
