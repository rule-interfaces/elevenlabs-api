public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.VoiceChanger {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.VoiceChanger {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.VoiceChanger.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.VoiceChanger.Item {
    public func convert(
        _ query: ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery,
        _ request: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.voiceChanger.convert(voiceId: self.voiceId, query, request)
    }

    public func stream(
        _ query: ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery,
        _ request: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.voiceChanger.stream(voiceId: self.voiceId, query, request)
    }
}
