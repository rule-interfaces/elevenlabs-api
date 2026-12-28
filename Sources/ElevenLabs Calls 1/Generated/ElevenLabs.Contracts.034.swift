import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Voices.Collection {
    public struct VoiceStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let collectionId: String
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Collection {
    public func voice(_ voiceId: String) -> ElevenLabs.Path.V1.Voices.Collection.VoiceStep { .init(contract: contract, collectionId: collectionId, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Collection.VoiceStep {
    public func add() async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceToUserVoiceCollectionResponseModel {
        try await self.contract.v1.voices.collections.voice.add(collectionId: self.collectionId, voiceId: self.voiceId)
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.RemoveVoiceFromUserVoiceCollectionResponseModel {
        try await self.contract.v1.voices.collections.voice.delete(collectionId: self.collectionId, voiceId: self.voiceId)
    }
}
