import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai {
    public struct Tags: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var tags: ElevenLabs.Path.V1.Convai.Tags { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Tags {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationTagsPageResponseModel {
        try await self.contract.v1.convai.tags.list(ElevenLabsContracts1.V1.Convai.Tags.Request.ListQuery(pageSize: pageSize, cursor: cursor))
    }

    public func create(title: String, description: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel {
        try await self.contract.v1.convai.tags.create(ElevenLabsContracts1.V1.Convai.Tags.Request.Create(title: title, description: description))
    }
}
