import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Conversation {
    public struct GetSignedUrl: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversation {
    public var getSignedUrl: ElevenLabs.Path.V1.Convai.Conversation.GetSignedUrl { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversation.GetSignedUrl {
    public func get(
        agentId: String,
        includeConversationId: Bool? = nil,
        branchId: String? = nil,
        versionId: String? = nil,
        environment: String? = nil,
        debugEventsRequest: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationSignedUrlResponseModel {
        try await self.contract.v1.convai.conversation.getSignedUrl.get(
            ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request.GetQuery(
                agentId: agentId,
                includeConversationId: includeConversationId,
                branchId: branchId,
                versionId: versionId,
                environment: environment,
                debugEventsRequest: debugEventsRequest
            )
        )
    }
}
