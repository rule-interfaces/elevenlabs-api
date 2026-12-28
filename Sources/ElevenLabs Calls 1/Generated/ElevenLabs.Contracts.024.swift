import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public struct Samples: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public var samples: ElevenLabs.Path.V1.Voices.Pvc.Item.Samples { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Samples {
    public func create(filesValue: [HTTP.Body.Multipart.File] = [], removeBackgroundNoise: Bool? = nil) async throws(ElevenLabs.Failure) -> [ElevenLabs.SampleResponseModel] {
        try await self.contract.v1.voices.pvc.samples.create(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create(filesValue: filesValue, removeBackgroundNoise: removeBackgroundNoise)
        )
    }
}
