public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToSpeech.Item.Stream {
    public struct WithTimestamps: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item.Stream {
    public var withTimestamps: ElevenLabs.Path.V1.TextToSpeech.Item.Stream.WithTimestamps { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item.Stream.WithTimestamps {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToSpeech.Stream.WithTimestamps.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<ElevenLabs.StreamingAudioChunkWithTimestampsResponseModel, ElevenLabs.Failure> {
        try await self.contract.v1.textToSpeech.stream.withTimestamps.create(voiceId: self.voiceId, query, request)
    }
}
