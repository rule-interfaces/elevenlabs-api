import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Text: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var text: ElevenLabs.Path.V1.Convai.KnowledgeBase.Text { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Text {
    public func create(text: String, name: String? = nil, parentFolderId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel {
        try await self.contract.v1.convai.knowledgeBase.text.create(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Text.Request.Create(text: text, name: name, parentFolderId: parentFolderId))
    }
}
