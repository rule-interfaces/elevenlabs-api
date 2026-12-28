import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public struct Summaries: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public var summaries: ElevenLabs.Path.V1.Convai.AgentTesting.Summaries { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting.Summaries {
    public func create(testIds: [String]) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestsSummariesByIdsResponseModel {
        try await self.contract.v1.convai.agentTesting.summaries.create(ElevenLabsContracts1.V1.Convai.AgentTesting.Summaries.Request.Create(testIds: testIds))
    }
}
