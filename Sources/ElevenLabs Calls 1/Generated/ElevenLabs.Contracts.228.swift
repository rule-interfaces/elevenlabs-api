import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Url: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var url: ElevenLabs.Path.V1.Convai.KnowledgeBase.Url { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Url {
    public func create(
        url: String,
        name: String? = nil,
        parentFolderId: String? = nil,
        enableAutoSync: Bool? = nil,
        autoRemove: Bool? = nil,
        minimumFrequencyDays: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel {
        try await self.contract.v1.convai.knowledgeBase.url.create(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Url.Request.Create(
                url: url,
                name: name,
                parentFolderId: parentFolderId,
                enableAutoSync: enableAutoSync,
                autoRemove: autoRemove,
                minimumFrequencyDays: minimumFrequencyDays
            )
        )
    }
}
