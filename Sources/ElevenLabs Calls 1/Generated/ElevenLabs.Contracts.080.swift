import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep {
    public struct Transcript: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep {
    public var transcript: ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript { .init(contract: contract, projectId: projectId, languageId: languageId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep.Transcript {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTargetTranscriptResponse {
        try await self.contract.v1.dubbing.project.language.transcript.get(projectId: self.projectId, languageId: self.languageId)
    }
}
