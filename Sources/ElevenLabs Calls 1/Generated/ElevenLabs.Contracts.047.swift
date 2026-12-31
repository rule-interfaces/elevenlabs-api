public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToDialogue.Stream {
    public struct WithTimestamps: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToDialogue.Stream {
    public var withTimestamps: ElevenLabs.Path.V1.TextToDialogue.Stream.WithTimestamps { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue.Stream.WithTimestamps {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToDialogue.Stream.WithTimestamps.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<ElevenLabs.StreamingAudioChunkWithTimestampsAndVoiceSegmentsResponseModel, ElevenLabs.Failure> {
        try await self.contract.v1.textToDialogue.stream.withTimestamps.create(query, request)
    }
}
