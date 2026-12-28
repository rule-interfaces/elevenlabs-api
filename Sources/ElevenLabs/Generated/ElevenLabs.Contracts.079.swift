public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public struct DependentAgents: Sendable {
        package let contract: ElevenLabsContracts.API
        package let analysisItemId: String
    }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public var dependentAgents: ElevenLabs.Path.V1.Convai.AnalysisItem.DependentAgents { .init(contract: contract, analysisItemId: analysisItemId) }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem.DependentAgents {
    public func get(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAnalysisItemDependentAgentsResponseModel {
        try await self.contract.v1.convai.analysisItems.dependentAgents.get(
            analysisItemId: self.analysisItemId,
            ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request.GetQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
