import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures {
    public struct Compile: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
        package let branchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures {
    public var compile: ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures.Compile { .init(contract: contract, agentId: agentId, branchId: branchId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item.Branch.Procedures.Compile {
    public func create() async throws(ElevenLabs.Failure) -> ElevenLabs.CompileProceduresResponseModel {
        try await self.contract.v1.convai.agents.branches.procedures.compile.create(agentId: self.agentId, branchId: self.branchId)
    }
}
