public import Byte
import ElevenLabs_Contracts_3
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.History {
    public struct Download: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.History {
    public var download: ElevenLabs.Path.V1.History.Download { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.History.Download {
    public func create(historyItemIds: [String], outputFormat: String? = nil) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.history.download.create(ElevenLabsContracts3.V1.History.Download.Request.Create(historyItemIds: historyItemIds, outputFormat: outputFormat))
    }
}
