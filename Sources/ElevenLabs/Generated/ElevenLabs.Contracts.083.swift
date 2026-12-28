public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai {
    public struct Batch: Sendable {
        package let contract: ElevenLabsContracts.API
        package let batchId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func batch(_ batchId: String) -> ElevenLabs.Path.V1.Convai.Batch { .init(contract: contract, batchId: batchId) }
}

extension ElevenLabs.Path.V1.Convai.Batch {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallDetailedResponse { try await self.contract.v1.convai.batchCalling.get(batchId: self.batchId) }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.batchCalling.delete(batchId: self.batchId) }

    public func cancel() async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse { try await self.contract.v1.convai.batchCalling.cancel(batchId: self.batchId) }

    public func retry() async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse { try await self.contract.v1.convai.batchCalling.retry(batchId: self.batchId) }
}
