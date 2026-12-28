public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.TextToVoice {
    public struct Design: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToVoice {
    public var design: ElevenLabs.Path.V1.TextToVoice.Design { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToVoice.Design {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToVoice.Design.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToVoice.Design.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoicePreviewsResponseModel {
        try await self.contract.v1.textToVoice.design.create(query, request)
    }
}
