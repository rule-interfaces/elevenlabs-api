import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Studio.Project {
    public struct MutedTracks: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public var mutedTracks: ElevenLabs.Path.V1.Studio.Project.MutedTracks { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Studio.Project.MutedTracks {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectMutedTracksResponseModel { try await self.contract.v1.studio.projects.mutedTracks.get(projectId: self.projectId) }
}
