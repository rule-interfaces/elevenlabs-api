import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public struct Sample: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public func sample(_ sampleId: String) -> ElevenLabs.Path.V1.Voices.Pvc.Item.Sample { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Sample {
    public func update(
        removeBackgroundNoise: Bool? = nil,
        selectedSpeakerIds: [String]? = nil,
        trimStartTime: Int64? = nil,
        trimEndTime: Int64? = nil,
        fileName: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel {
        try await self.contract.v1.voices.pvc.samples.update(
            voiceId: self.voiceId,
            sampleId: self.sampleId,
            ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Update(
                removeBackgroundNoise: removeBackgroundNoise,
                selectedSpeakerIds: selectedSpeakerIds,
                trimStartTime: trimStartTime,
                trimEndTime: trimEndTime,
                fileName: fileName
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteVoiceSampleResponseModel {
        try await self.contract.v1.voices.pvc.samples.delete(voiceId: self.voiceId, sampleId: self.sampleId)
    }

    public func separateSpeakers() async throws(ElevenLabs.Failure) -> ElevenLabs.StartSpeakerSeparationResponseModel {
        try await self.contract.v1.voices.pvc.samples.separateSpeakers(voiceId: self.voiceId, sampleId: self.sampleId)
    }
}
