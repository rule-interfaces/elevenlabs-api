public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai {
    public struct AnalysisItems: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var analysisItems: ElevenLabs.Path.V1.Convai.AnalysisItems { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItems {
    public func list(
        search: String? = nil,
        pageSize: Int64? = nil,
        kind: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.Kind? = nil,
        analysisItemIds: [String]? = nil,
        createdByUserId: String? = nil,
        sortDirection: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery.SortDirection? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemsResponseModel {
        try await self.contract.v1.convai.analysisItems.list(
            ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.ListQuery(
                search: search,
                pageSize: pageSize,
                kind: kind,
                analysisItemIds: analysisItemIds,
                createdByUserId: createdByUserId,
                sortDirection: sortDirection,
                cursor: cursor
            )
        )
    }

    public func create(_ request: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel {
        try await self.contract.v1.convai.analysisItems.create(request)
    }
}
