import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.Conversations {
    public struct Resolve: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversations {
    public var resolve: ElevenLabs.Path.V1.Convai.Conversations.Resolve { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversations.Resolve {
    public func get(agentId: String, reference: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel {
        try await self.contract.v1.convai.conversations.resolve.get(ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request.GetQuery(agentId: agentId, reference: reference))
    }
}
