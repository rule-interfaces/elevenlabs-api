public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.DubbingStep.Audio {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dubbingId: String
        package let languageCode: String
    }
}

extension ElevenLabs.Path.V1.DubbingStep.Audio {
    public func callAsFunction(_ languageCode: String) -> ElevenLabs.Path.V1.DubbingStep.Audio.Item { .init(contract: contract, dubbingId: dubbingId, languageCode: languageCode) }
}

extension ElevenLabs.Path.V1.DubbingStep.Audio.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.dubbing.audio.get(dubbingId: self.dubbingId, languageCode: self.languageCode) }
}
