import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Voices {
    public struct Accents: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices {
    public var accents: ElevenLabs.Path.V1.Voices.Accents { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices.Accents {
    public func get(language: String? = nil, modelId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoiceAccentsResponseModel {
        try await self.contract.v1.voices.accents.get(ElevenLabsContracts3.V1.Voices.Accents.Request.GetQuery(language: language, modelId: modelId))
    }
}
