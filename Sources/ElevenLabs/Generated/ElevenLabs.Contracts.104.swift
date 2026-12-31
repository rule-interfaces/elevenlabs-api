public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4

extension ElevenLabs.Path.V1.Music {
    public struct Plan: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var plan: ElevenLabs.Path.V1.Music.Plan { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Plan {
    public func create(
        prompt: String,
        enableLogging: Bool? = nil,
        musicLengthMs: Int64? = nil,
        sourceCompositionPlan: ElevenLabsContracts4.V1.Music.Plan.Request.Create.SourceCompositionPlan? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Plan.Request.Create.ModelId? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Music.Plan.Reply.Create {
        try await self.contract.v1.music.plan.create(
            ElevenLabsContracts4.V1.Music.Plan.Request.CreateQuery(enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.Plan.Request.Create(prompt: prompt, musicLengthMs: musicLengthMs, sourceCompositionPlan: sourceCompositionPlan, modelId: modelId)
        )
    }
}
