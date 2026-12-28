public import Byte
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public struct Captcha: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item {
    public var captcha: ElevenLabs.Path.V1.Voices.Pvc.Item.Captcha { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Pvc.Item.Captcha {
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.voices.pvc.captcha.get(voiceId: self.voiceId) }

    public func create(recording: HTTP.Body.Multipart.File) async throws(ElevenLabs.Failure) -> ElevenLabs.VerifyPVCVoiceCaptchaResponseModel {
        try await self.contract.v1.voices.pvc.captcha.create(voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Pvc.Captcha.Request.Create(recording: recording))
    }
}
