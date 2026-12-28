import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Convai.Conversation {
    public struct Token: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversation {
    public var token: ElevenLabs.Path.V1.Convai.Conversation.Token { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversation.Token {
    public func get(
        agentId: String,
        participantName: String? = nil,
        branchId: String? = nil,
        versionId: String? = nil,
        environment: String? = nil,
        debugEventsRequest: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.TokenResponseModel {
        try await self.contract.v1.convai.conversation.token.get(
            ElevenLabsContracts1.V1.Convai.Conversation.Token.Request.GetQuery(
                agentId: agentId,
                participantName: participantName,
                branchId: branchId,
                versionId: versionId,
                environment: environment,
                debugEventsRequest: debugEventsRequest
            )
        )
    }
}
