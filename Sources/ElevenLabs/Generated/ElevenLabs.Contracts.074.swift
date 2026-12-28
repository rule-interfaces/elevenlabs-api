public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Tool {
    public struct DependentAgents: Sendable {
        package let contract: ElevenLabsContracts.API
        package let toolId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Tool {
    public var dependentAgents: ElevenLabs.Path.V1.Convai.Tool.DependentAgents { .init(contract: contract, toolId: toolId) }
}

extension ElevenLabs.Path.V1.Convai.Tool.DependentAgents {
    public func get(cursor: String? = nil, pageSize: Int64? = nil, includeBranches: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetToolDependentAgentsResponseModel {
        try await self.contract.v1.convai.tools.dependentAgents.get(
            toolId: self.toolId,
            ElevenLabsContracts2.V1.Convai.Tools.DependentAgents.Request.GetQuery(cursor: cursor, pageSize: pageSize, includeBranches: includeBranches)
        )
    }
}
