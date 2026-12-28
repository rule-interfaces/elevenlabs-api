import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public struct SpeakerStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let speakerId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public func speaker(_ speakerId: String) -> ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep { .init(contract: contract, dubbingId: dubbingId, speakerId: speakerId) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.SpeakerStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func segment(startTime: Double, endTime: Double, text: String? = nil, translations: [String: String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentCreateResponse {
        try await self.contract.v1.dubbing.resource.speaker.segment(
            dubbingId: self.dubbingId,
            speakerId: self.speakerId,
            ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Segment(startTime: startTime, endTime: endTime, text: text, translations: translations)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        speakerName: String? = nil,
        voiceId: String? = nil,
        voiceStability: Double? = nil,
        voiceSimilarity: Double? = nil,
        voiceStyle: Double? = nil,
        languages: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerUpdatedResponse {
        try await self.contract.v1.dubbing.resource.speaker.update(
            dubbingId: self.dubbingId,
            speakerId: self.speakerId,
            ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.Request.Update(
                speakerName: speakerName,
                voiceId: voiceId,
                voiceStability: voiceStability,
                voiceSimilarity: voiceSimilarity,
                voiceStyle: voiceStyle,
                languages: languages
            )
        )
    }
}
