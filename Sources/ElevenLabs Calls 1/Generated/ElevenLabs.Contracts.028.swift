import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public struct Waveform: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public var waveform: ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Waveform { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Waveform {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSampleVisualWaveformResponseModel {
        try await self.contract.v1.voices.pvc.samples.waveform.get(voiceId: self.voiceId, sampleId: self.sampleId)
    }
}
