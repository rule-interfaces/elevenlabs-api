public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public struct Usage: Sendable {
        package let contract: ElevenLabsContracts.API
        package let workspaceId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace {
    public var usage: ElevenLabs.Path.V1.Reception.Reseller.Workspace.Usage { .init(contract: contract, workspaceId: workspaceId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspace.Usage {
    public func get(startUnix: Int64, endUnix: Int64) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspaceUsage {
        try await self.contract.v1.reception.reseller.workspaces.usage.get(
            workspaceId: self.workspaceId,
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.GetQuery(startUnix: startUnix, endUnix: endUnix)
        )
    }
}
