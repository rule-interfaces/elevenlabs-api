public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public struct Versions: Sendable {
        package let contract: ElevenLabsContracts.API
        package let analysisItemId: String
    }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public var versions: ElevenLabs.Path.V1.Convai.AnalysisItem.Versions { .init(contract: contract, analysisItemId: analysisItemId) }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem.Versions {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemVersionsResponseModel {
        try await self.contract.v1.convai.analysisItems.versions.list(
            analysisItemId: self.analysisItemId,
            ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
