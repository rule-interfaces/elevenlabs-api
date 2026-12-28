import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public struct SegmentStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let segmentId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public func segment(_ segmentId: String) -> ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.SegmentStep { .init(contract: contract, projectId: projectId, segmentId: segmentId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.SegmentStep {
    public func update(text: String? = nil, speakerId: String? = nil, startS: Double? = nil, endS: Double? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceSegmentUpdateResponse {
        try await self.contract.v1.dubbing.project.transcript.segment.update(
            projectId: self.projectId,
            segmentId: self.segmentId,
            ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Update(text: text, speakerId: speakerId, startS: startS, endS: endS)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTranscriptRevisionResponse {
        try await self.contract.v1.dubbing.project.transcript.segment.delete(projectId: self.projectId, segmentId: self.segmentId)
    }
}
