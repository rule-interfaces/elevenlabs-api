public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces {
    public struct Usage: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces {
    public var usage: ElevenLabs.Path.V1.Reception.Reseller.Workspaces.Usage { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Workspaces.Usage {
    public func list(startUnix: Int64, endUnix: Int64, cursor: String? = nil, pageSize: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWorkspacesUsageResponse {
        try await self.contract.v1.reception.reseller.workspaces.usage.list(
            ElevenLabsContracts5.V1.Reception.Reseller.Workspaces.Usage.Request.ListQuery(startUnix: startUnix, endUnix: endUnix, cursor: cursor, pageSize: pageSize)
        )
    }
}
