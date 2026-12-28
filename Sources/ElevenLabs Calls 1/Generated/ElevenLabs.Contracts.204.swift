import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct TestInvocations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var testInvocations: ElevenLabs.Path.V1.Convai.TestInvocations { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.TestInvocations {
    public func list(
        agentId: String? = nil,
        branchId: String? = nil,
        createdByUserId: String? = nil,
        testId: String? = nil,
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        versionId: String? = nil,
        pageSize: Int64? = nil,
        search: String? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestInvocationsPageResponseModel {
        try await self.contract.v1.convai.testInvocations.list(
            ElevenLabsContracts1.V1.Convai.TestInvocations.Request.ListQuery(
                agentId: agentId,
                branchId: branchId,
                createdByUserId: createdByUserId,
                testId: testId,
                startTime: startTime,
                endTime: endTime,
                versionId: versionId,
                pageSize: pageSize,
                search: search,
                cursor: cursor
            )
        )
    }
}
