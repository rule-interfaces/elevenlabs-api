public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct AudioNativeStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func audioNative(_ projectId: String) -> ElevenLabs.Path.V1.AudioNativeStep { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.AudioNativeStep {
    public func content(file: HTTP.Body.Multipart.File? = nil, autoConvert: Bool? = nil, autoPublish: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeEditContentResponseModel {
        try await self.contract.v1.audioNative.contentProjectId(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId(file: file, autoConvert: autoConvert, autoPublish: autoPublish)
        )
    }
}
