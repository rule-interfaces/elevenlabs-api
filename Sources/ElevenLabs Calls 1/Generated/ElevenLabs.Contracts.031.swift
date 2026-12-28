import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
        package let speakerId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker {
    public var audio: ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker.Audio { .init(contract: contract, voiceId: voiceId, sampleId: sampleId, speakerId: speakerId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker.Audio {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerAudioResponseModel {
        try await self.contract.v1.voices.pvc.samples.speakers.audio.get(voiceId: self.voiceId, sampleId: self.sampleId, speakerId: self.speakerId)
    }
}
