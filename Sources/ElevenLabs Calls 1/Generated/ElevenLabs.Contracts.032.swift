import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices {
    public struct Collection: Sendable {
        package let contract: ElevenLabsContracts.API
        package let collectionId: String
    }
}

extension ElevenLabs.Path.V1.Voices {
    public func collection(_ collectionId: String) -> ElevenLabs.Path.V1.Voices.Collection { .init(contract: contract, collectionId: collectionId) }
}

extension ElevenLabs.Path.V1.Voices.Collection {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel { try await self.contract.v1.voices.collections.get(collectionId: self.collectionId) }

    public func update(title: String? = nil, icon: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel {
        try await self.contract.v1.voices.collections.update(collectionId: self.collectionId, ElevenLabsContracts3.V1.Voices.Collections.Request.Update(title: title, icon: icon))
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteUserVoiceCollectionResponseModel {
        try await self.contract.v1.voices.collections.delete(collectionId: self.collectionId)
    }
}
