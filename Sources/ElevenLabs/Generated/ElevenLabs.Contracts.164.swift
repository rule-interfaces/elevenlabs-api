public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import JSON

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct BulkOperations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var bulkOperations: ElevenLabs.Path.V1.Reception.Reseller.BulkOperations { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.BulkOperations {
    public func list(cursor: String? = nil, pageSize: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationsResponse {
        try await self.contract.v1.reception.reseller.bulkOperations.list(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.ListQuery(cursor: cursor, pageSize: pageSize))
    }

    public func create(operation: String, idempotencyKey: String, rows: [JSON]) async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationResponse {
        try await self.contract.v1.reception.reseller.bulkOperations.create(
            ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.Create(operation: operation, idempotencyKey: idempotencyKey, rows: rows)
        )
    }
}
