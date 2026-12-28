public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public struct Usage: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public var usage: ElevenLabs.Path.V1.Workspace.Analytics.Usage { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Analytics.Usage {
    public func create(
        startTime: Int64,
        endTime: Int64,
        intervalSeconds: Int64,
        groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create.GroupBy]? = nil,
        filters: [ElevenLabs.MetronomeUsageColumnFilter]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
        try await self.contract.v1.workspace.analytics.usage.create(
            ElevenLabsContracts4.V1.Workspace.Analytics.Usage.Request.Create(startTime: startTime, endTime: endTime, intervalSeconds: intervalSeconds, groupBy: groupBy, filters: filters)
        )
    }
}
