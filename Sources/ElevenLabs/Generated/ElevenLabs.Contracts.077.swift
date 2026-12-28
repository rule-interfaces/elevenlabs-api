public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public struct Attachments: Sendable {
        package let contract: ElevenLabsContracts.API
        package let analysisItemId: String
    }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem {
    public var attachments: ElevenLabs.Path.V1.Convai.AnalysisItem.Attachments { .init(contract: contract, analysisItemId: analysisItemId) }
}

extension ElevenLabs.Path.V1.Convai.AnalysisItem.Attachments {
    public func update(
        source: ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update.Source,
        attach: [ElevenLabs.AnalysisItemAttachmentDestination]? = nil,
        detach: [ElevenLabs.AnalysisItemAttachmentDestination]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateAnalysisItemAttachmentsResponseModel {
        try await self.contract.v1.convai.analysisItems.attachments.update(
            analysisItemId: self.analysisItemId,
            ElevenLabsContracts2.V1.Convai.AnalysisItems.Attachments.Request.Update(source: source, attach: attach, detach: detach)
        )
    }
}
