public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public var stream: ElevenLabs.Path.V1.TextToSpeech.Item.Stream { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item.Stream {
    public func callAsFunction(
        _ query: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery,
        _ request: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.textToSpeech.stream(voiceId: self.voiceId, query, request)
    }
}
