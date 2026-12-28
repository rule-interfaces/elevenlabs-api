import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public var audio: ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Audio { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Audio {
    public func get(removeBackgroundNoise: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSamplePreviewResponseModel {
        try await self.contract.v1.voices.pvc.samples.audio.get(
            voiceId: self.voiceId,
            sampleId: self.sampleId,
            ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request.GetQuery(removeBackgroundNoise: removeBackgroundNoise)
        )
    }
}
