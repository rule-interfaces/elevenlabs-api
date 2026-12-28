public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1 {
    public struct LipsyncStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let lipsyncId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func lipsync(_ lipsyncId: String) -> ElevenLabs.Path.V1.LipsyncStep { .init(contract: contract, lipsyncId: lipsyncId) }
}

extension ElevenLabs.Path.V1.LipsyncStep {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.LipsyncResponse { try await self.contract.v1.lipsync.get(lipsyncId: self.lipsyncId) }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.lipsync.delete(lipsyncId: self.lipsyncId) }
}
