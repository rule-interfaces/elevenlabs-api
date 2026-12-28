public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai {
    public struct Secrets: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var secrets: ElevenLabs.Path.V1.Convai.Secrets { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Secrets {
    public func list(
        pageSize: Int64? = nil,
        dependencyLimit: Int64? = nil,
        search: String? = nil,
        includeDependencies: Bool? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetWorkspaceSecretsResponseModel {
        try await self.contract.v1.convai.secrets.list(
            ElevenLabsContracts2.V1.Convai.Secrets.Request.ListQuery(pageSize: pageSize, dependencyLimit: dependencyLimit, search: search, includeDependencies: includeDependencies, cursor: cursor)
        )
    }

    public func create(name: String, value: String) async throws(ElevenLabs.Failure) -> ElevenLabs.PostWorkspaceSecretResponseModel {
        try await self.contract.v1.convai.secrets.create(ElevenLabsContracts2.V1.Convai.Secrets.Request.Create(name: name, value: value))
    }
}
