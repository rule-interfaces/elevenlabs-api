public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Batch {
    public struct Export: Sendable {
        package let contract: ElevenLabsContracts.API
        package let batchId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Batch {
    public var export: ElevenLabs.Path.V1.Convai.Batch.Export { .init(contract: contract, batchId: batchId) }
}

extension ElevenLabs.Path.V1.Convai.Batch.Export {
    public func get(limit: Int64? = nil) async throws(ElevenLabs.Failure) -> String {
        try await self.contract.v1.convai.batchCalling.export.get(batchId: self.batchId, ElevenLabsContracts2.V1.Convai.BatchCalling.Export.Request.GetQuery(limit: limit))
    }
}
