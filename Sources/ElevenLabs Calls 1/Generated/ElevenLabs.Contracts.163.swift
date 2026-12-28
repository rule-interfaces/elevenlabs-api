import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation {
    public var stream: ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation.Stream { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation.Stream {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        simulationSpecification: ElevenLabs.ConversationSimulationSpecification,
        extraEvaluationCriteria: [ElevenLabs.PromptEvaluationCriteria]? = nil,
        newTurnsLimit: Int64? = nil
    ) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.convai.agents.simulateConversation.stream.create(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.Stream.Request.Create(
                simulationSpecification: simulationSpecification,
                extraEvaluationCriteria: extraEvaluationCriteria,
                newTurnsLimit: newTurnsLimit
            )
        )
    }
}
