import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public struct Segment: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public var segment: ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segment { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript.Segment {
    public func create(text: String, speakerId: String, startS: Double, endS: Double) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceSegmentUpdateResponse {
        try await self.contract.v1.dubbing.project.transcript.segment.create(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Dubbing.Project.Transcript.Segment.Request.Create(text: text, speakerId: speakerId, startS: startS, endS: endS)
        )
    }
}
