public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.DubbingStep.Transcript {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let languageCode: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcript {
    public func callAsFunction(_ languageCode: String) -> ElevenLabs.Path.V1.DubbingStep.Transcript.Item { .init(contract: contract, dubbingId: dubbingId, languageCode: languageCode) }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcript.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        formatType: ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery.FormatType? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts3.V1.Dubbing.Transcript.Reply.Get {
        try await self.contract.v1.dubbing.transcript.get(
            dubbingId: self.dubbingId,
            languageCode: self.languageCode,
            ElevenLabsContracts3.V1.Dubbing.Transcript.Request.GetQuery(formatType: formatType)
        )
    }
}
