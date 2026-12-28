public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct DependentAgents: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var dependentAgents: ElevenLabs.Path.V1.Convai.KnowledgeBase.DependentAgents { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.DependentAgents {
    public func create(
        _ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery,
        _ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel {
        try await self.contract.v1.convai.knowledgeBase.dependentAgents.create(query, request)
    }
}
