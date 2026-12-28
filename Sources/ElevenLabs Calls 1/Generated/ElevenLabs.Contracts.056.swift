import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.User {
    public struct Subscription: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.User {
    public var subscription: ElevenLabs.Path.V1.User.Subscription { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.User.Subscription {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ExtendedSubscriptionResponseModel { try await self.contract.v1.user.subscription.get() }
}
