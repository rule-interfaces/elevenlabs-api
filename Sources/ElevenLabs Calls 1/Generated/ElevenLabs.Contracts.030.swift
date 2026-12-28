public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public struct Speaker: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
        package let speakerId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public func speaker(_ speakerId: String) -> ElevenLabs.Path.V1.Voices.Pvc.Item.Sample.Speaker { .init(contract: contract, voiceId: voiceId, sampleId: sampleId, speakerId: speakerId) }
}
