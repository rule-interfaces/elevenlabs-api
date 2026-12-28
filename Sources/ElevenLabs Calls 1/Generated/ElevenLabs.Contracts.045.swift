public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1 {
    public struct TextToDialogue: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var textToDialogue: ElevenLabs.Path.V1.TextToDialogue { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToDialogue.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToDialogue.Request.Create
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.textToDialogue.create(query, request)
    }
}
