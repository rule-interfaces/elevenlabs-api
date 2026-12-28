import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public struct SegmentStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
        package let segmentId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public func segment(_ segmentId: String) -> ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.SegmentStep {
        .init(contract: contract, projectId: projectId, languageId: languageId, segmentId: segmentId)
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.SegmentStep {
    public func update(translation: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTargetSegmentUpdateResponse {
        try await self.contract.v1.dubbing.project.language.transcript.segment.update(
            projectId: self.projectId,
            languageId: self.languageId,
            segmentId: self.segmentId,
            ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segment.Request.Update(translation: translation)
        )
    }
}
