public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct Detailed: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var detailed: ElevenLabs.Path.V1.Music.Detailed { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Detailed {
    public func create(
        _ query: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Detailed.Request.Create
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.detailed.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts4.V1.Music.Detailed.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Detailed.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.Detailed.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.detailed.create(query, request)
    }
}
