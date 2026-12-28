public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public struct Create: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public var create: ElevenLabs.Path.V1.Convai.AgentTesting.Create { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting.Create {
    public func create(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Create.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentTestResponseModel {
        try await self.contract.v1.convai.agentTesting.create.create(request)
    }
}
