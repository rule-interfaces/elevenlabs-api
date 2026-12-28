public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Files: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var files: ElevenLabs.Path.V1.Convai.ConversationStep.Files { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Files {
    public func create(file: HTTP.Body.Multipart.File) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIFileUploadResponseModel {
        try await self.contract.v1.convai.conversations.files.create(conversationId: self.conversationId, ElevenLabsContracts1.V1.Convai.Conversations.Files.Request.Create(file: file))
    }
}
