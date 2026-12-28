import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public struct Speakers: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public var speakers: ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speakers { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speakers {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerSeparationResponseModel {
        try await self.contract.v1.voices.pvc.samples.speakers.get(voiceId: self.voiceId, sampleId: self.sampleId)
    }
}
