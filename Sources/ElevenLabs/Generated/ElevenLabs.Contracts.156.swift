public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller {
    public struct TierLadder: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller {
    public var tierLadder: ElevenLabs.Path.V1.Reception.Reseller.TierLadder { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.TierLadder {
    public func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.ResellerTierResponse] { try await self.contract.v1.reception.reseller.tierLadder.list() }
}
