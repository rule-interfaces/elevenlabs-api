public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Workspace {
    public struct AuditLogs: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public var auditLogs: ElevenLabs.Path.V1.Workspace.AuditLogs { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspace.AuditLogs {
    public func list(
        limit: Int64? = nil,
        cursor: String? = nil,
        timeFromUnixMs: Int64? = nil,
        timeToUnixMs: Int64? = nil,
        actorUid: String? = nil,
        className: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ClassName? = nil,
        activityName: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ActivityName? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAuditLogsPageResponse {
        try await self.contract.v1.workspace.auditLogs.list(
            ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery(
                limit: limit,
                cursor: cursor,
                timeFromUnixMs: timeFromUnixMs,
                timeToUnixMs: timeToUnixMs,
                actorUid: actorUid,
                className: className,
                activityName: activityName
            )
        )
    }
}
