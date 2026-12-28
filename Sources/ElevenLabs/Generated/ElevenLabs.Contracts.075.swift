public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Tool {
    public struct Executions: Sendable {
        package let contract: ElevenLabsContracts.API
        package let toolId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Tool {
    public var executions: ElevenLabs.Path.V1.Convai.Tool.Executions { .init(contract: contract, toolId: toolId) }
}

extension ElevenLabs.Path.V1.Convai.Tool.Executions {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        isError: Bool? = nil,
        agentId: String? = nil,
        branchId: String? = nil,
        startTime: Double? = nil,
        endTime: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetToolExecutionsPageResponseModel {
        try await self.contract.v1.convai.tools.executions.list(
            toolId: self.toolId,
            ElevenLabsContracts2.V1.Convai.Tools.Executions.Request.ListQuery(
                cursor: cursor,
                pageSize: pageSize,
                isError: isError,
                agentId: agentId,
                branchId: branchId,
                startTime: startTime,
                endTime: endTime
            )
        )
    }
}
