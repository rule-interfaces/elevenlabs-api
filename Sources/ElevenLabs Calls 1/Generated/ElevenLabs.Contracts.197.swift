public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage {
    public struct Calculate: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage {
    public var calculate: ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage.Calculate { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agent.Item.LlmUsage.Calculate {
    public func create(
        promptLength: Int64? = nil,
        numberOfPages: Int64? = nil,
        ragEnabled: Bool? = nil,
        serviceTier: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.ServiceTier? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.LLMUsageCalculatorResponseModel {
        try await self.contract.v1.convai.agent.llmUsage.calculate.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create(promptLength: promptLength, numberOfPages: numberOfPages, ragEnabled: ragEnabled, serviceTier: serviceTier)
        )
    }
}
