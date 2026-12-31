public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToDialogue {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public var stream: ElevenLabs.Path.V1.TextToDialogue.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue.Stream {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.textToDialogue.stream.create(query, request)
    }
}
