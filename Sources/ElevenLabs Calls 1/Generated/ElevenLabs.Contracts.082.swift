import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public struct Segments: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public var segments: ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Segments { .init(contract: contract, projectId: projectId, languageId: languageId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Segments {
    public func update(segments: [String: ElevenLabs.DubbingTargetSegmentUpdateRequest]) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingBulkTargetSegmentUpdateResponse {
        try await self.contract.v1.dubbing.project.language.transcript.segments.update(
            projectId: self.projectId,
            languageId: self.languageId,
            ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Segments.Request.Update(segments: segments)
        )
    }
}
