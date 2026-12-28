public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1 {
    public struct History: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var history: ElevenLabs.Path.V1.History { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.History {
    public func list(
        pageSize: Int64? = nil,
        startAfterHistoryItemId: String? = nil,
        voiceId: String? = nil,
        modelId: String? = nil,
        dateBeforeUnix: Int64? = nil,
        dateAfterUnix: Int64? = nil,
        sortDirection: ElevenLabsContracts3.V1.History.Request.ListQuery.SortDirection? = nil,
        search: String? = nil,
        source: ElevenLabsContracts3.V1.History.Request.ListQuery.Source? = nil,
        sources: [ElevenLabsContracts3.V1.History.Request.ListQuery.Sources]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSpeechHistoryResponseModel {
        try await self.contract.v1.history.list(
            ElevenLabsContracts3.V1.History.Request.ListQuery(
                pageSize: pageSize,
                startAfterHistoryItemId: startAfterHistoryItemId,
                voiceId: voiceId,
                modelId: modelId,
                dateBeforeUnix: dateBeforeUnix,
                dateAfterUnix: dateAfterUnix,
                sortDirection: sortDirection,
                search: search,
                source: source,
                sources: sources
            )
        )
    }
}
