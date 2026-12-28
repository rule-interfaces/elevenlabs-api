import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Voices {
    public struct Pvc: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices {
    public var pvc: ElevenLabs.Path.V1.Voices.Pvc { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices.Pvc {
    public func create(name: String, language: String, description: String? = nil, labels: [String: String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel {
        try await self.contract.v1.voices.pvc.create(ElevenLabsContracts3.V1.Voices.Pvc.Request.Create(name: name, language: language, description: description, labels: labels))
    }
}
