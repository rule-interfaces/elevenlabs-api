public import Byte
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.HistoryItem {
    public struct Audio: Sendable {
        package let contract: ElevenLabsContracts.API
        package let historyItemId: String
    }
}

extension ElevenLabs.Path.V1.HistoryItem {
    public var audio: ElevenLabs.Path.V1.HistoryItem.Audio { .init(contract: contract, historyItemId: historyItemId) }
}

extension ElevenLabs.Path.V1.HistoryItem.Audio {
    public func get() async throws(ElevenLabs.Failure) -> [Byte] { try await self.contract.v1.history.audio.get(historyItemId: self.historyItemId) }
}
