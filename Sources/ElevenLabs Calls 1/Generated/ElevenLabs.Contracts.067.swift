public import Byte
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.Studio.Project {
    public struct ProjectSnapshot: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
        package let projectSnapshotId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public func projectSnapshot(_ projectSnapshotId: String) -> ElevenLabs.Path.V1.Studio.Project.ProjectSnapshot {
        .init(contract: contract, projectId: projectId, projectSnapshotId: projectSnapshotId)
    }
}

extension ElevenLabs.Path.V1.Studio.Project.ProjectSnapshot {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectSnapshotExtendedResponseModel {
        try await self.contract.v1.studio.projects.snapshots.get(projectId: self.projectId, projectSnapshotId: self.projectSnapshotId)
    }

    public func stream(convertToMpeg: Bool? = nil) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.studio.projects.snapshots.stream(
            projectId: self.projectId,
            projectSnapshotId: self.projectSnapshotId,
            ElevenLabsContracts3.V1.Studio.Projects.Snapshots.Request.Stream(convertToMpeg: convertToMpeg)
        )
    }

    public func archive() async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.studio.projects.snapshots.archive(projectId: self.projectId, projectSnapshotId: self.projectSnapshotId)
    }
}
