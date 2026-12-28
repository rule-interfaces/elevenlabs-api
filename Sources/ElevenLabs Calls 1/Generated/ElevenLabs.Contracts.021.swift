import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Voices.Add {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let publicUserId: String
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Add {
    public func callAsFunction(_ publicUserId: String, _ voiceId: String) -> ElevenLabs.Path.V1.Voices.Add.Item { .init(contract: contract, publicUserId: publicUserId, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Add.Item {
    public func share(newName: String, bookmarked: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel {
        try await self.contract.v1.voices.add.share(publicUserId: self.publicUserId, voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Add.Request.Share(newName: newName, bookmarked: bookmarked))
    }
}
