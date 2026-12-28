import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.AudioIsolation {
    public struct HistoryItem: Sendable {
        package let contract: ElevenLabsContracts.API
        package let historyItemId: String
    }
}

extension ElevenLabs.Path.V1.AudioIsolation {
    public func historyItem(_ historyItemId: String) -> ElevenLabs.Path.V1.AudioIsolation.HistoryItem { .init(contract: contract, historyItemId: historyItemId) }
}

extension ElevenLabs.Path.V1.AudioIsolation.HistoryItem {
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.audioIsolation.history.delete(historyItemId: self.historyItemId) }
}
