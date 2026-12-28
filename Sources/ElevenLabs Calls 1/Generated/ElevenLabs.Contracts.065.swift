import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Studio.Project.Chapter {
    public struct Snapshots: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let chapterId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapter {
    public var snapshots: ElevenLabs.Path.V1.Studio.Project.Chapter.Snapshots { .init(contract: contract, projectId: projectId, chapterId: chapterId) }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapter.Snapshots {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ChapterSnapshotsResponseModel {
        try await self.contract.v1.studio.projects.chapters.snapshots.list(projectId: self.projectId, chapterId: self.chapterId)
    }
}
