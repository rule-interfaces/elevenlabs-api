public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.TextToSpeech {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToSpeech {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.TextToSpeech.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public func convert(
        _ query: ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery,
        _ request: ElevenLabsContracts3.V1.TextToSpeech.Request.Convert
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.textToSpeech.convert(voiceId: self.voiceId, query, request)
    }

    public func withTimestamps(
        _ query: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery,
        _ request: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioWithTimestampsResponseModel {
        try await self.contract.v1.textToSpeech.withTimestamps(voiceId: self.voiceId, query, request)
    }
}
