public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Analytics.Query {
    public struct UsageByProductOverTime: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Analytics.Query {
    public var usageByProductOverTime: ElevenLabs.Path.V1.Workspace.Analytics.Query.UsageByProductOverTime { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Analytics.Query.UsageByProductOverTime {
    public func create(
        startTime: Int64,
        endTime: Int64,
        intervalSeconds: Int64? = nil,
        groupBy: [ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create.GroupBy]? = nil,
        filters: [ElevenLabs.ColumnFilter]? = nil,
        timeZone: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
        try await self.contract.v1.workspace.analytics.query.usageByProductOverTime.create(
            ElevenLabsContracts4.V1.Workspace.Analytics.Query.UsageByProductOverTime.Request.Create(
                startTime: startTime,
                endTime: endTime,
                intervalSeconds: intervalSeconds,
                groupBy: groupBy,
                filters: filters,
                timeZone: timeZone
            )
        )
    }
}
