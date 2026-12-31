public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.GeneratedVoice {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
        package let generatedVoiceId: String
    }
}

extension ElevenLabs.Path.V1.GeneratedVoice {
    public var stream: ElevenLabs.Path.V1.GeneratedVoice.Stream { .init(contract: contract, generatedVoiceId: generatedVoiceId) }
}

extension ElevenLabs.Path.V1.GeneratedVoice.Stream {
    public func get() async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> { try await self.contract.v1.textToVoice.stream.get(generatedVoiceId: self.generatedVoiceId) }
}
