import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Groups {
    public struct Search: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Groups {
    public var search: ElevenLabs.Path.V1.Workspace.Groups.Search { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Groups.Search {
    public func list(name: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.WorkspaceGroupByNameResponseModel] {
        try await self.contract.v1.workspace.groups.search.list(ElevenLabsContracts4.V1.Workspace.Groups.Search.Request.ListQuery(name: name))
    }
}
