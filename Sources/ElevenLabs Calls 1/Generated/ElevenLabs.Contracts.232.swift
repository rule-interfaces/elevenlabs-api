import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Folder: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var folder: ElevenLabs.Path.V1.Convai.KnowledgeBase.Folder { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Folder {
    public func create(
        name: String,
        parentFolderId: String? = nil,
        enableAutoSync: Bool? = nil,
        autoRemove: Bool? = nil,
        minimumFrequencyDays: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel {
        try await self.contract.v1.convai.knowledgeBase.folder.create(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Folder.Request.Create(
                name: name,
                parentFolderId: parentFolderId,
                enableAutoSync: enableAutoSync,
                autoRemove: autoRemove,
                minimumFrequencyDays: minimumFrequencyDays
            )
        )
    }
}
