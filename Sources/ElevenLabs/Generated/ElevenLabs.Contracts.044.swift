public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep {
    public var audio: ElevenLabs.Path.V1.Convai.ConversationStep.Audio { .init(contract: contract, conversationId: conversationId) }
}

extension ElevenLabs.Path.V1.Convai.ConversationStep.Audio {
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.convai.conversations.audio.get(conversationId: self.conversationId) }
}
