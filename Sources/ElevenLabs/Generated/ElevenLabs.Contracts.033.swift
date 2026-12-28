public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Realtime {
    public struct ConversationGroups: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime {
    public var conversationGroups: ElevenLabs.Path.V1.Convai.Realtime.ConversationGroups { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Realtime.ConversationGroups {
    public func list(pageSize: Int64? = nil, search: String? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupsResponseModel {
        try await self.contract.v1.convai.realtime.conversationGroups.list(
            ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.ListQuery(pageSize: pageSize, search: search, cursor: cursor)
        )
    }

    public func create(title: String, description: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationGroupResponseModel {
        try await self.contract.v1.convai.realtime.conversationGroups.create(ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups.Request.Create(title: title, description: description))
    }
}
