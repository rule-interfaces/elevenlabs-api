public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct EnvironmentVariables: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var environmentVariables: ElevenLabs.Path.V1.Convai.EnvironmentVariables { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.EnvironmentVariables {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        label: String? = nil,
        environment: String? = nil,
        type: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery.TypeValue? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariablesListResponse {
        try await self.contract.v1.convai.environmentVariables.list(
            ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.ListQuery(cursor: cursor, pageSize: pageSize, label: label, environment: environment, type: type)
        )
    }

    public func create(_ request: ElevenLabsContracts2.V1.Convai.EnvironmentVariables.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.EnvironmentVariableResponse {
        try await self.contract.v1.convai.environmentVariables.create(request)
    }
}
