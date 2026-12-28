public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct DependentAgents: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var dependentAgents: ElevenLabs.Path.V1.Convai.Documentation.DependentAgents { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.DependentAgents {
    public func get(
        dependentType: ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery.DependentType? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetKnowledgeBaseDependentAgentsResponseModel {
        try await self.contract.v1.convai.knowledgeBase.dependentAgents.get(
            documentationId: self.documentationId,
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.DependentAgents.Request.GetQuery(dependentType: dependentType, pageSize: pageSize, cursor: cursor)
        )
    }
}
