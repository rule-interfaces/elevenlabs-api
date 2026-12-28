public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Agents {
    public struct Create: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Agents {
    public var create: ElevenLabs.Path.V1.Convai.Agents.Create { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Create {
    public func create(
        _ query: ElevenLabsContracts1.V1.Convai.Agents.Create.Request.CreateQuery,
        _ request: ElevenLabsContracts1.V1.Convai.Agents.Create.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentResponseModel {
        try await self.contract.v1.convai.agents.create.create(query, request)
    }
}
