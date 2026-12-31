public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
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
        documentIds: [String],
        dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery.DependentType? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel {
        try await self.contract.v1.convai.knowledgeBase.dependentAgents.create(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.CreateQuery(dependentType: dependentType, pageSize: pageSize, cursor: cursor),
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.Create(documentIds: documentIds)
        )
    }
}
