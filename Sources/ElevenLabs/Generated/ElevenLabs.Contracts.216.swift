public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.DubbingStep.Transcripts.Item {
    public struct FormatType: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let languageCode: String
        package let formatType: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcripts.Item {
    public func formatType(_ formatType: String) -> ElevenLabs.Path.V1.DubbingStep.Transcripts.Item.FormatType {
        .init(contract: contract, dubbingId: dubbingId, languageCode: languageCode, formatType: formatType)
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Transcripts.Item.FormatType {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingTranscriptsResponseModel {
        try await self.contract.v1.dubbing.transcripts.format.get(dubbingId: self.dubbingId, languageCode: self.languageCode, formatType: self.formatType)
    }
}
