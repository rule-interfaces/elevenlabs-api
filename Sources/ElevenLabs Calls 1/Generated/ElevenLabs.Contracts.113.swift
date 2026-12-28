import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Workspace {
    public struct Groups: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var groups: ElevenLabs.Path.V1.Workspace.Groups { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Groups {
    public func list() async throws(ElevenLabs.Failure) -> [String: ElevenLabs.WorkspaceGroupResponseModel] { try await self.contract.v1.workspace.groups.list() }
}
