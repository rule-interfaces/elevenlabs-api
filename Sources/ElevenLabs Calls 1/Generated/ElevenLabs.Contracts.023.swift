import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Voices.Pvc {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.Voices.Pvc.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public func update(name: String? = nil, language: String? = nil, description: String? = nil, labels: [String: String]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel {
        try await self.contract.v1.voices.pvc.update(voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Pvc.Request.Update(name: name, language: language, description: description, labels: labels))
    }

    public func train(modelId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.StartPVCVoiceTrainingResponseModel {
        try await self.contract.v1.voices.pvc.train(voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Pvc.Request.Train(modelId: modelId))
    }

    public func verification(filesValue: [HTTP.Body.Multipart.File] = [], extraText: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.RequestPVCManualVerificationResponseModel {
        try await self.contract.v1.voices.pvc.verification(voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification(filesValue: filesValue, extraText: extraText))
    }
}
