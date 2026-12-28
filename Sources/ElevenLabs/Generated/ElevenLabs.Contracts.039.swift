public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct Test: Sendable {
        package let contract: ElevenLabsContracts.API
        package let testId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func test(_ testId: String) -> ElevenLabs.Path.V1.Convai.Test { .init(contract: contract, testId: testId) }
}

extension ElevenLabs.Path.V1.Convai.Test {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Get { try await self.contract.v1.convai.agentTesting.get(testId: self.testId) }

    public func replace(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.Request.ReplaceBody) async throws(ElevenLabs.Failure) -> ElevenLabsContracts1.V1.Convai.AgentTesting.Reply.Replace {
        try await self.contract.v1.convai.agentTesting.replace(testId: self.testId, request)
    }

    public func delete() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.agentTesting.delete(testId: self.testId) }
}
