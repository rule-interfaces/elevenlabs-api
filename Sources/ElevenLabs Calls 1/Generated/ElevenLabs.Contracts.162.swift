import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct SimulateConversation: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var simulateConversation: ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SimulateConversation {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        simulationSpecification: ElevenLabs.ConversationSimulationSpecification,
        extraEvaluationCriteria: [ElevenLabs.PromptEvaluationCriteria]? = nil,
        newTurnsLimit: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentSimulatedChatTestResponseModel {
        try await self.contract.v1.convai.agents.simulateConversation(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.SimulateConversation.RequestValues.CallAsFunction(
                simulationSpecification: simulationSpecification,
                extraEvaluationCriteria: extraEvaluationCriteria,
                newTurnsLimit: newTurnsLimit
            )
        )
    }
}
