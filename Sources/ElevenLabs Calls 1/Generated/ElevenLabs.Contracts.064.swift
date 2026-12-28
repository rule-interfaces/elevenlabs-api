import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Studio.Project {
    public struct Chapter: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let chapterId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public func chapter(_ chapterId: String) -> ElevenLabs.Path.V1.Studio.Project.Chapter { .init(contract: contract, projectId: projectId, chapterId: chapterId) }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapter {
    public func convert(regenerateOutdated: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvertChapterResponseModel {
        try await self.contract.v1.studio.projects.chapters.convert(
            projectId: self.projectId,
            chapterId: self.chapterId,
            ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.ConvertQuery(regenerateOutdated: regenerateOutdated)
        )
    }

    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ChapterWithContentResponseModel {
        try await self.contract.v1.studio.projects.chapters.get(projectId: self.projectId, chapterId: self.chapterId)
    }

    public func update(name: String? = nil, content: ElevenLabs.ChapterContentInputModel? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.EditChapterResponseModel {
        try await self.contract.v1.studio.projects.chapters.update(
            projectId: self.projectId,
            chapterId: self.chapterId,
            ElevenLabsContracts3.V1.Studio.Projects.Chapters.Request.Update(name: name, content: content)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteChapterResponseModel {
        try await self.contract.v1.studio.projects.chapters.delete(projectId: self.projectId, chapterId: self.chapterId)
    }
}
