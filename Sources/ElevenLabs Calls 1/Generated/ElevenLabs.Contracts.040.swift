public import Byte
import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Voices.Item.Sample {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
        package let sampleId: String
    }
}

extension ElevenLabs.Path.V1.Voices.Item.Sample {
    public var audio: ElevenLabs.Path.V1.Voices.Item.Sample.Audio { .init(contract: contract, voiceId: voiceId, sampleId: sampleId) }
}

extension ElevenLabs.Path.V1.Voices.Item.Sample.Audio {
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.voices.samples.audio.get(voiceId: self.voiceId, sampleId: self.sampleId) }
}
