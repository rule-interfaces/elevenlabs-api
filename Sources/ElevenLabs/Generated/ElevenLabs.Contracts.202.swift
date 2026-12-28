public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1 {
    public struct HistoryItem: Sendable {
        package let contract: ElevenLabsContracts.API
        package let historyItemId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func historyItem(_ historyItemId: String) -> ElevenLabs.Path.V1.HistoryItem { .init(contract: contract, historyItemId: historyItemId) }
}

extension ElevenLabs.Path.V1.HistoryItem {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechHistoryItemResponseModel { try await self.contract.v1.history.get(historyItemId: self.historyItemId) }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteHistoryItemResponse { try await self.contract.v1.history.delete(historyItemId: self.historyItemId) }
}
