import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Users {
    public struct FindByIdentity: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Users {
    public var findByIdentity: ElevenLabs.Path.V1.Convai.Users.FindByIdentity { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Users.FindByIdentity {
    public func create(value: String, namespace: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.FindAgentsUserByIdentityResponseModel {
        try await self.contract.v1.convai.users.findByIdentity.create(ElevenLabsContracts1.V1.Convai.Users.FindByIdentity.Request.Create(value: value, namespace: namespace))
    }
}
