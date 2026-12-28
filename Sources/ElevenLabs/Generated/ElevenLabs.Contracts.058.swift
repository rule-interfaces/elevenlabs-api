public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai {
    public struct Tag: Sendable {
        package let contract: ElevenLabsContracts.API
        package let tagId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func tag(_ tagId: String) -> ElevenLabs.Path.V1.Convai.Tag { .init(contract: contract, tagId: tagId) }
}

extension ElevenLabs.Path.V1.Convai.Tag {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel { try await self.contract.v1.convai.tags.get(tagId: self.tagId) }

    public func update(title: String? = nil, description: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationTagResponseModel {
        try await self.contract.v1.convai.tags.update(tagId: self.tagId, ElevenLabsContracts1.V1.Convai.Tags.Request.Update(title: title, description: description))
    }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.tags.delete(tagId: self.tagId) }
}
