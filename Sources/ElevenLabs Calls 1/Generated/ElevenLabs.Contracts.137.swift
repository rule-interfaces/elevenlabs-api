public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1 {
    public struct SpeechToText: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var speechToText: ElevenLabs.Path.V1.SpeechToText { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SpeechToText {
    public func create(
        _ query: ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.SpeechToText.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply {
        try await self.contract.v1.speechToText.create(query, request).body
    }

    public func createReply(
        _ query: ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.SpeechToText.Request.Create
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply> {
        try await self.contract.v1.speechToText.create(query, request)
    }
}
