public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct VideoToMusic: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var videoToMusic: ElevenLabs.Path.V1.Music.VideoToMusic { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.VideoToMusic {
    public func create(
        _ query: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.videoToMusic.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.VideoToMusic.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.VideoToMusic.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.videoToMusic.create(query, request)
    }
}
