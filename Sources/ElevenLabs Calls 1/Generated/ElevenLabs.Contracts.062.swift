import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Studio.Project {
    public struct Snapshots: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public var snapshots: ElevenLabs.Path.V1.Studio.Project.Snapshots { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Studio.Project.Snapshots {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectSnapshotsResponseModel { try await self.contract.v1.studio.projects.snapshots.list(projectId: self.projectId) }
}
