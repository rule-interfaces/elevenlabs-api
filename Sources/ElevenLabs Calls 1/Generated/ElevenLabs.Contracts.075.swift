import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public struct Transcript: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep {
    public var transcript: ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Dubbing.ProjectStep.Transcript {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingSourceTranscriptResponse { try await self.contract.v1.dubbing.project.transcript.get(projectId: self.projectId) }
}
