import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let segmentId: String
        package let language: String
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment {
    public func callAsFunction(_ segmentId: String, _ language: String) -> ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment.Item {
        .init(contract: contract, dubbingId: dubbingId, segmentId: segmentId, language: language)
    }
}

extension ElevenLabs.Path.V1.Dubbing.ResourceStep.Segment.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(startTime: Double? = nil, endTime: Double? = nil, text: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.SegmentUpdateResponse {
        try await self.contract.v1.dubbing.resource.segment.update(
            dubbingId: self.dubbingId,
            segmentId: self.segmentId,
            language: self.language,
            ElevenLabsContracts3.V1.Dubbing.Resource.Segment.Request.Update(startTime: startTime, endTime: endTime, text: text)
        )
    }
}
