public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.AudioIsolation {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.AudioIsolation {
    public var stream: ElevenLabs.Path.V1.AudioIsolation.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioIsolation.Stream {
    public func create(
        audio: HTTP.Body.Multipart.File,
        fileFormat: ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create.Values.FileFormat? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.audioIsolation.stream.create(ElevenLabsContracts3.V1.AudioIsolation.Stream.Request.Create(audio: audio, fileFormat: fileFormat))
    }
}
