import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Voices {
    public struct Collections: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices {
    public var collections: ElevenLabs.Path.V1.Voices.Collections { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices.Collections {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.GetUserVoiceCollectionsResponseModel { try await self.contract.v1.voices.collections.list() }

    public func create(title: String, icon: String) async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel {
        try await self.contract.v1.voices.collections.create(ElevenLabsContracts3.V1.Voices.Collections.Request.Create(title: title, icon: icon))
    }
}
