public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public struct Requests: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace.Analytics {
    public var requests: ElevenLabs.Path.V1.Workspace.Analytics.Requests { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.Analytics.Requests {
    public func create(
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        limit: Int64? = nil,
        sort: ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create.Sort? = nil,
        filters: [ElevenLabs.ColumnFilter]? = nil,
        search: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
        try await self.contract.v1.workspace.analytics.requests.create(
            ElevenLabsContracts4.V1.Workspace.Analytics.Requests.Request.Create(startTime: startTime, endTime: endTime, limit: limit, sort: sort, filters: filters, search: search)
        )
    }
}
