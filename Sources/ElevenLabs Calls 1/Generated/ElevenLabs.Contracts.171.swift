import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public struct Deployments: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public var deployments: ElevenLabs.Path.V1.Convai.Agents.Item.Deployments { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Deployments {
    public func list(page: Int64? = nil, pageSize: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ListResponseAgentDeploymentHistoryItem {
        try await self.contract.v1.convai.agents.deployments.list(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.ListQuery(page: page, pageSize: pageSize))
    }

    public func create(deploymentRequest: ElevenLabs.AgentDeploymentRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.AgentDeploymentResponse {
        try await self.contract.v1.convai.agents.deployments.create(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Deployments.Request.Create(deploymentRequest: deploymentRequest))
    }
}
