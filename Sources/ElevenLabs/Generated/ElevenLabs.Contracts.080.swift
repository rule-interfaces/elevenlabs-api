public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct Secret: Sendable {
        package let contract: ElevenLabsContracts.API
        package let secretId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func secret(_ secretId: String) -> ElevenLabs.Path.V1.Convai.Secret { .init(contract: contract, secretId: secretId) }
}

extension ElevenLabs.Path.V1.Convai.Secret {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.ConvAIWorkspaceStoredSecretConfig { try await self.contract.v1.convai.secrets.get(secretId: self.secretId) }

    public func update(name: String, value: String) async throws(ElevenLabs.Failure) -> ElevenLabs.PostWorkspaceSecretResponseModel {
        try await self.contract.v1.convai.secrets.update(secretId: self.secretId, ElevenLabsContracts2.V1.Convai.Secrets.Request.Update(name: name, value: value))
    }

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.secrets.delete(secretId: self.secretId) }
}
