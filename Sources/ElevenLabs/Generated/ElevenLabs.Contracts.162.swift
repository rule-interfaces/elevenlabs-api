public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public struct Upcoming: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing {
    public var upcoming: ElevenLabs.Path.V1.Reception.Reseller.Billing.Upcoming { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Reseller.Billing.Upcoming {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerUpcomingPaymentsResponse { try await self.contract.v1.reception.reseller.billing.upcoming.list() }
}
