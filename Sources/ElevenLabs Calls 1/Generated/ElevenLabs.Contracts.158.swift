import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct SubagentDependents: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var subagentDependents: ElevenLabs.Path.V1.Convai.Agents.Item.SubagentDependents { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.SubagentDependents {
    public func get(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentSubagentDependentsResponseModel {
        try await self.contract.v1.convai.agents.subagentDependents.get(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.SubagentDependents.Request.GetQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
