import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.AudioEffects {
    public struct Catalog: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.AudioEffects {
    public var catalog: ElevenLabs.Path.V1.AudioEffects.Catalog { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioEffects.Catalog {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AudioEffectsCatalogResponseModel { try await self.contract.v1.audioEffects.catalog.get() }
}
