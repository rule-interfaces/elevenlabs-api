import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Studio.Project {
    public struct Chapters: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public var chapters: ElevenLabs.Path.V1.Studio.Project.Chapters { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapters {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.GetChaptersResponseModel { try await self.contract.v1.studio.projects.chapters.list(projectId: self.projectId) }

    public func create(name: String, fromUrl: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddChapterResponseModel {
        try await self.contract.v1.studio.projects.chapters.create(projectId: self.projectId, ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Create(name: name, fromUrl: fromUrl))
    }
}
