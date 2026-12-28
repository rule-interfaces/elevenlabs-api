import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public struct Language: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public var language: ElevenLabs.Path.V1.Dubbing.ProjectStep.Language { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Language {
    public func list(cursor: String? = nil, pageSize: Int64? = nil, status: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageListResponse {
        try await self.contract.v1.dubbing.project.language.list(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.ListQuery(cursor: cursor, pageSize: pageSize, status: status)
        )
    }

    public func create(
        targetLanguage: String,
        voiceSettings: ElevenLabs.VoiceSettings? = nil,
        translations: [String: String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingLanguageResponse {
        try await self.contract.v1.dubbing.project.language.create(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Dubbing.Project.Language.Request.Create(targetLanguage: targetLanguage, voiceSettings: voiceSettings, translations: translations)
        )
    }
}
