import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public struct BulkMove: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public var bulkMove: ElevenLabs.Path.V1.Convai.AgentTesting.BulkMove { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting.BulkMove {
    public func create(entityIds: [String], moveTo: String? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.agentTesting.bulkMove.create(ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request.Create(entityIds: entityIds, moveTo: moveTo))
    }
}
