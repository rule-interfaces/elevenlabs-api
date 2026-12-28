public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct TestInvocation: Sendable {
        package let contract: ElevenLabsContracts.API
        package let testInvocationId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func testInvocation(_ testInvocationId: String) -> ElevenLabs.Path.V1.Convai.TestInvocation { .init(contract: contract, testInvocationId: testInvocationId) }
}

extension ElevenLabs.Path.V1.Convai.TestInvocation {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel {
        try await self.contract.v1.convai.testInvocations.get(testInvocationId: self.testInvocationId)
    }

    public func update(name: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel {
        try await self.contract.v1.convai.testInvocations.update(testInvocationId: self.testInvocationId, ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Update(name: name))
    }

    public func cancel() async throws(ElevenLabs.Failure) { try await self.contract.v1.convai.testInvocations.cancel(testInvocationId: self.testInvocationId) }

    public func resubmit(
        testRunIds: [String],
        agentId: String,
        agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel? = nil,
        branchId: String? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.testInvocations.resubmit(
            testInvocationId: self.testInvocationId,
            ElevenLabsContracts1.V1.Convai.TestInvocations.Request.Resubmit(testRunIds: testRunIds, agentId: agentId, agentConfigOverride: agentConfigOverride, branchId: branchId)
        )
    }
}
