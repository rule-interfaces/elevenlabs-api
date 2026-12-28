public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.TextToDialogue {
    public struct WithTimestamps: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public var withTimestamps: ElevenLabs.Path.V1.TextToDialogue.WithTimestamps { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue.WithTimestamps {
    public func create(
        _ query: ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.CreateQuery,
        _ request: ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioWithTimestampsAndVoiceSegmentsResponseModel {
        try await self.contract.v1.textToDialogue.withTimestamps.create(query, request)
    }
}
