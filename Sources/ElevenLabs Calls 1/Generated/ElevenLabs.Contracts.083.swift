import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public struct Regenerate: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public var regenerate: ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Regenerate { .init(contract: contract, projectId: projectId, languageId: languageId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript.Regenerate {
    public func create(segmentIds: [String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingRegenerateResponse {
        try await self.contract.v1.dubbing.project.language.transcript.regenerate.create(
            projectId: self.projectId,
            languageId: self.languageId,
            ElevenLabsContracts3.V1.Dubbing.Project.Language.Transcript.Regenerate.Request.Create(segmentIds: segmentIds)
        )
    }
}
