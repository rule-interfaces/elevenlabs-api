import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public struct Speaker: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public var speaker: ElevenLabs.Path.V1.Dubbing.ResourceStep.Speaker { .init(contract: contract, dubbingId: dubbingId) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Speaker {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        speakerName: String? = nil,
        voiceId: String? = nil,
        voiceStability: Double? = nil,
        voiceSimilarity: Double? = nil,
        voiceStyle: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerCreatedResponse {
        try await self.contract.v1.dubbing.resource.speaker.create(
            dubbingId: self.dubbingId,
            ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Create(
                speakerName: speakerName,
                voiceId: voiceId,
                voiceStability: voiceStability,
                voiceSimilarity: voiceSimilarity,
                voiceStyle: voiceStyle
            )
        )
    }
}
