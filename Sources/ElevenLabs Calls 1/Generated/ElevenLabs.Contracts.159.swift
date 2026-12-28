import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Widget: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var widget: ElevenLabs.Path.V1.Convai.Agents.Item.Widget { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Widget {
    public func get(conversationSignature: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentEmbedResponseModel {
        try await self.contract.v1.convai.agents.widget.get(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Widget.Request.GetQuery(conversationSignature: conversationSignature))
    }
}
