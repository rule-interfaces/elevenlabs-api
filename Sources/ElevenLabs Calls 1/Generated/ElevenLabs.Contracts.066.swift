public import Byte
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.Studio.Project.Chapter {
    public struct ChapterSnapshot: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let chapterId: String
        package let chapterSnapshotId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapter {
    public func chapterSnapshot(_ chapterSnapshotId: String) -> ElevenLabs.Path.V1.Studio.Project.Chapter.ChapterSnapshot {
        .init(contract: contract, projectId: projectId, chapterId: chapterId, chapterSnapshotId: chapterSnapshotId)
    }
}

extension ElevenLabs.Path.V1.Studio.Project.Chapter.ChapterSnapshot {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ChapterSnapshotExtendedResponseModel {
        try await self.contract.v1.studio.projects.chapters.snapshots.get(projectId: self.projectId, chapterId: self.chapterId, chapterSnapshotId: self.chapterSnapshotId)
    }

    public func stream(convertToMpeg: Bool? = nil) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.studio.projects.chapters.snapshots.stream(
            projectId: self.projectId,
            chapterId: self.chapterId,
            chapterSnapshotId: self.chapterSnapshotId,
            ElevenLabsContracts3.V1.Studio.Projects.Chapters.Snapshots.Request.Stream(convertToMpeg: convertToMpeg)
        )
    }
}
