import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Voices.Item {
    public struct Sample: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Item {
    public func sample(_ sampleId: String) -> ElevenLabs.Path.V1.Voices.Item.Sample { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Item.Sample {
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteSampleResponseModel { try await self.contract.v1.voices.samples.delete(voiceId: self.voiceId, sampleId: self.sampleId) }
}
