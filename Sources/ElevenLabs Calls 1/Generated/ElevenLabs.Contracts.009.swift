public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct AudioIsolation: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var audioIsolation: ElevenLabs.Path.V1.AudioIsolation { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioIsolation {
    public func create(
        audio: HTTP.Body.Multipart.File,
        fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Request.Create.Values.FileFormat? = nil,
        previewB64: String? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.audioIsolation.create(ElevenLabsContracts3.V1.AudioIsolation.Request.Create(audio: audio, fileFormat: fileFormat, previewB64: previewB64))
    }
}
