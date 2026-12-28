import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public struct Segments: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public var segments: ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segments { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segments {
    public func update(segments: [String: ElevenLabs.DubbingSegmentUpdateRequest]) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingBulkSourceSegmentUpdateResponse {
        try await self.contract.v1.dubbing.project.transcript.segments.update(projectId: self.projectId, ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segments.Request.Update(segments: segments))
    }
}
