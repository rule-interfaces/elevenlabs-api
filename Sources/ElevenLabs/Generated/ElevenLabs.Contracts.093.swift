public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai {
    public struct Environment: Sendable {
        package let contract: ElevenLabsContracts.API
        package let environment: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func environment(_ environment: String) -> ElevenLabs.Path.V1.Convai.Environment { .init(contract: contract, environment: environment) }
}

extension ElevenLabs.Path.V1.Convai.Environment {
    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.environments.delete(environment: self.environment) }
}
