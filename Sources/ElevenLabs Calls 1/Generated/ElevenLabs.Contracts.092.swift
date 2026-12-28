import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep {
    public struct SimilarVoices: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let speakerId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep {
    public var similarVoices: ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep.SimilarVoices { .init(contract: contract, dubbingId: dubbingId, speakerId: speakerId) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep.SimilarVoices {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.SimilarVoicesForSpeakerResponse {
        try await self.contract.v1.dubbing.resource.speaker.similarVoices.get(dubbingId: self.dubbingId, speakerId: self.speakerId)
    }
}
