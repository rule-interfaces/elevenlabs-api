public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1 {
    public struct SoundGeneration: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var soundGeneration: ElevenLabs.Path.V1.SoundGeneration { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SoundGeneration {
    public func create(
        _ query: ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.SoundGeneration.Request.Create
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.soundGeneration.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.SoundGeneration.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.soundGeneration.create(query, request)
    }
}
