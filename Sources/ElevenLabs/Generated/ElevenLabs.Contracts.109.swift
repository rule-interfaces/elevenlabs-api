public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import JSON

extension ElevenLabs.Path.V1.Music.Detailed {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music.Detailed {
    public var stream: ElevenLabs.Path.V1.Music.Detailed.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Detailed.Stream {
    public func create(
        _ query: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<JSON, ElevenLabs.Failure> {
        try await self.contract.v1.music.detailed.stream.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Detailed.Stream.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Detailed.Stream.Reply.CreateHeaders, HTTP.Stream<JSON, ElevenLabs.Failure>> {
        try await self.contract.v1.music.detailed.stream.create(query, request)
    }
}
