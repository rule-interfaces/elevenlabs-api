public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Secret {
    public struct ResourceType: Sendable {
        package let contract: ElevenLabsContracts.API
        package let secretId: String
        package let resourceType: String
    }
}

extension ElevenLabs.Path.V1.Convai.Secret {
    public func resourceType(_ resourceType: String) -> ElevenLabs.Path.V1.Convai.Secret.ResourceType { .init(contract: contract, secretId: secretId, resourceType: resourceType) }
}

extension ElevenLabs.Path.V1.Convai.Secret.ResourceType {
    public func get(pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetSecretDependenciesResponseModel {
        try await self.contract.v1.convai.secrets.dependencies.get(
            secretId: self.secretId,
            resourceType: self.resourceType,
            ElevenLabsContracts2.V1.Convai.Secrets.Dependencies.Request.GetQuery(pageSize: pageSize, cursor: cursor)
        )
    }
}
