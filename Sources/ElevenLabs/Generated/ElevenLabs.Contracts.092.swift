public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai {
    public struct EnvVar: Sendable {
        package let contract: ElevenLabsContracts.API
        package let envVarId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func envVar(_ envVarId: String) -> ElevenLabs.Path.V1.Convai.EnvVar { .init(contract: contract, envVarId: envVarId) }
}

extension ElevenLabs.Path.V1.Convai.EnvVar {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse { try await self.contract.v1.convai.environmentVariables.get(envVarId: self.envVarId) }

    public func update(values: [String: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update.Values]) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse {
        try await self.contract.v1.convai.environmentVariables.update(envVarId: self.envVarId, ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.Update(values: values))
    }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.environmentVariables.delete(envVarId: self.envVarId) }
}
