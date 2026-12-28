import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public struct SegmentStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let segmentId: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep {
    public func segment(_ segmentId: String) -> ElevenLabs.Path.V1.Dubbing.ResourceStep.SegmentStep { .init(contract: contract, dubbingId: dubbingId, segmentId: segmentId) }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.SegmentStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentDeleteResponse {
        try await self.contract.v1.dubbing.resource.segment.delete(dubbingId: self.dubbingId, segmentId: self.segmentId)
    }
}
