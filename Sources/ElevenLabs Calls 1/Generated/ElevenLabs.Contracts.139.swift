public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.SpeechToText {
    public struct Transcription: Sendable {
        package let contract: ElevenLabsContracts.API
        package let transcriptionId: String
    }
}

extension ElevenLabs.Path.V1.SpeechToText {
    public func transcription(_ transcriptionId: String) -> ElevenLabs.Path.V1.SpeechToText.Transcription { .init(contract: contract, transcriptionId: transcriptionId) }
}

extension ElevenLabs.Path.V1.SpeechToText.Transcription {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.SpeechToText.Transcripts.Reply.Get {
        try await self.contract.v1.speechToText.transcripts.get(transcriptionId: self.transcriptionId)
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.speechToText.transcripts.delete(transcriptionId: self.transcriptionId) }
}
