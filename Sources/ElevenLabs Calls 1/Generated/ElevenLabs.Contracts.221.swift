public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.LlmUsage {
    public struct Calculate: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.LlmUsage {
    public var calculate: ElevenLabs.Path.V1.Convai.LlmUsage.Calculate { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.LlmUsage.Calculate {
    public func create(
        promptLength: Int64,
        numberOfPages: Int64,
        ragEnabled: Bool,
        serviceTier: ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Request.Create.ServiceTier? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.LLMUsageCalculatorResponseModel {
        try await self.contract.v1.convai.llmUsage.calculate.create(
            ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate.Request.Create(promptLength: promptLength, numberOfPages: numberOfPages, ragEnabled: ragEnabled, serviceTier: serviceTier)
        )
    }
}
