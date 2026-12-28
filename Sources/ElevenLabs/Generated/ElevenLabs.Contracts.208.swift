public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1 {
    public struct DubbingStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func dubbing(_ dubbingId: String) -> ElevenLabs.Path.V1.DubbingStep { .init(contract: contract, dubbingId: dubbingId) }
}

extension ElevenLabs.Path.V1.DubbingStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingMetadataResponse { try await self.contract.v1.dubbing.get(dubbingId: self.dubbingId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteDubbingResponseModel { try await self.contract.v1.dubbing.delete(dubbingId: self.dubbingId) }
}
