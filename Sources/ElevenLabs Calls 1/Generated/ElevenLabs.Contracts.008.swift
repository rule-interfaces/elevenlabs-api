public import Byte
public import ElevenLabs_Contracts_3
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
        text: String,
        outputFormat: String? = nil,
        enableLogging: Bool? = nil,
        loop: Bool? = nil,
        durationSeconds: Double? = nil,
        promptInfluence: Double? = nil,
        modelId: ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.soundGeneration.create(
            ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts3.V1.SoundGeneration.Request.Create(text: text, loop: loop, durationSeconds: durationSeconds, promptInfluence: promptInfluence, modelId: modelId)
        ).body
    }

    public func createReply(
        text: String,
        outputFormat: String? = nil,
        enableLogging: Bool? = nil,
        loop: Bool? = nil,
        durationSeconds: Double? = nil,
        promptInfluence: Double? = nil,
        modelId: ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.soundGeneration.create(
            ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts3.V1.SoundGeneration.Request.Create(text: text, loop: loop, durationSeconds: durationSeconds, promptInfluence: promptInfluence, modelId: modelId)
        )
    }
}
