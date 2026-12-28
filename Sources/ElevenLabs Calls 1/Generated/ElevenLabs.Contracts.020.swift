public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Voices {
    public struct Add: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Voices {
    public var add: ElevenLabs.Path.V1.Voices.Add { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices.Add {
    public func create(
        name: String,
        filesValue: [HTTP.Body.Multipart.File] = [],
        removeBackgroundNoise: Bool? = nil,
        description: String? = nil,
        labels: ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceIVCResponseModel {
        try await self.contract.v1.voices.add.create(
            ElevenLabsContracts3.V1.Voices.Add.Request.Create(name: name, filesValue: filesValue, removeBackgroundNoise: removeBackgroundNoise, description: description, labels: labels)
        )
    }
}
