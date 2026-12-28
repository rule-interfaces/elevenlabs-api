public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Flows.TextToSpeech {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let generationId: String
    }
}

extension ElevenLabs.Path.V1.Flows.TextToSpeech {
    public func callAsFunction(_ generationId: String) -> ElevenLabs.Path.V1.Flows.TextToSpeech.Item { .init(contract: contract, generationId: generationId) }
}

extension ElevenLabs.Path.V1.Flows.TextToSpeech.Item {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationResponse { try await self.contract.v1.flows.textToSpeech.get(generationId: self.generationId) }
}
