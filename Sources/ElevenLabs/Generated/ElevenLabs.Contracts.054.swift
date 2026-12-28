public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct File: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
        package let fileId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public func file(_ fileId: String) -> ElevenLabs.Path.V1.Convai.ConversationStep.File { .init(contract: contract, conversationId: conversationId, fileId: fileId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.File {
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.convai.conversations.files.get(conversationId: self.conversationId, fileId: self.fileId) }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIFileUploadResponseModel {
        try await self.contract.v1.convai.conversations.files.delete(conversationId: self.conversationId, fileId: self.fileId)
    }
}
