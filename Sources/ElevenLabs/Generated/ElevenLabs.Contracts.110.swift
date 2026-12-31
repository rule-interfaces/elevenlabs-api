public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var stream: ElevenLabs.Path.V1.Music.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Stream {
    public func create(
        _ query: ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Stream.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.music.stream.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts4.V1.Music.Stream.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Stream.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Stream.Reply.CreateHeaders, HTTP.Stream<[Byte], ElevenLabs.Failure>> {
        try await self.contract.v1.music.stream.create(query, request)
    }
}
