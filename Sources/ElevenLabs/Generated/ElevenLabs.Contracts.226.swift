public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1 {
    public struct Asset: Sendable {
        package let contract: ElevenLabsContracts.API
        package let assetId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func asset(_ assetId: String) -> ElevenLabs.Path.V1.Asset { .init(contract: contract, assetId: assetId) }
}

extension ElevenLabs.Path.V1.Asset {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AssetResponse { try await self.contract.v1.assets.get(assetId: self.assetId) }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.assets.delete(assetId: self.assetId) }
}
