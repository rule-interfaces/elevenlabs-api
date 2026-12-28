import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing {
    public struct ProjectStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing {
    public func project(_ projectId: String) -> ElevenLabs.Path.V1.Dubbing.ProjectStep { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectResponse { try await self.contract.v1.dubbing.project.get(projectId: self.projectId) }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.dubbing.project.delete(projectId: self.projectId) }
}
