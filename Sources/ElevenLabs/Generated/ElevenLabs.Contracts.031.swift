public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai {
    public struct Environments: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var environments: ElevenLabs.Path.V1.Convai.Environments { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Environments {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentsListResponse { try await self.contract.v1.convai.environments.list() }

    public func create(name: String) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentResponse {
        try await self.contract.v1.convai.environments.create(ElevenLabsContracts2.V1.Convai.Environments.Request.Create(name: name))
    }
}
