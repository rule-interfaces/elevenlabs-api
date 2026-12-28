import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public struct LanguageStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let languageId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public func language(_ languageId: String) -> ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep { .init(contract: contract, projectId: projectId, languageId: languageId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.LanguageStep {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageResponse {
        try await self.contract.v1.dubbing.project.language.get(projectId: self.projectId, languageId: self.languageId)
    }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.dubbing.project.language.delete(projectId: self.projectId, languageId: self.languageId) }
}
