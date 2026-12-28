public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs.Path.V1.Convai.Realtime {
    public struct ConversationGroup: Sendable {
        package let contract: ElevenLabsContracts.API
        package let conversationGroupId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime {
    public func conversationGroup(_ conversationGroupId: String) -> ElevenLabs.Path.V1.Convai.Realtime.ConversationGroup { .init(contract: contract, conversationGroupId: conversationGroupId) }
}

extension ElevenLabs.Path.V1.Convai.Realtime.ConversationGroup {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel {
        try await self.contract.v1.convai.realtime.conversationGroups.get(conversationGroupId: self.conversationGroupId)
    }

    public func update(title: String? = nil, description: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel {
        try await self.contract.v1.convai.realtime.conversationGroups.update(
            conversationGroupId: self.conversationGroupId,
            ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Update(title: title, description: description)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.realtime.conversationGroups.delete(conversationGroupId: self.conversationGroupId) }
}
