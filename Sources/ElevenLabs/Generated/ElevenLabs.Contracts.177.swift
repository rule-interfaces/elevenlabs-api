public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct Batch: Sendable {
        package let contract: ElevenLabsContracts.API
        package let batchId: String
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public func batch(_ batchId: String) -> ElevenLabs.Path.V1.Reception.Reseller.Batch { .init(contract: contract, batchId: batchId) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Batch {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationResponse { try await self.contract.v1.reception.reseller.bulkOperations.get(batchId: self.batchId) }
}
