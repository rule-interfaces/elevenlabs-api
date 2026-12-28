public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct AnalysisItem: Sendable {
        package let contract: ElevenLabsContracts.API
        package let analysisItemId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func analysisItem(_ analysisItemId: String) -> ElevenLabs.Path.V1.Convai.AnalysisItem { .init(contract: contract, analysisItemId: analysisItemId) }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel { try await self.contract.v1.convai.analysisItems.get(analysisItemId: self.analysisItemId) }

    public func update(_ request: ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.UpdateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel {
        try await self.contract.v1.convai.analysisItems.update(analysisItemId: self.analysisItemId, request)
    }

    public func delete(force: Bool? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.analysisItems.delete(analysisItemId: self.analysisItemId, ElevenLabsContracts2.V1.Convai.AnalysisItems.Request.DeleteQuery(force: force))
    }

    public func copy() async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemResponseModel { try await self.contract.v1.convai.analysisItems.copy(analysisItemId: self.analysisItemId) }
}
