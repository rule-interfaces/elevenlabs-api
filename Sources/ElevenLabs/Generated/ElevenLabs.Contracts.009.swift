public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.BatchCalling {
    public struct Workspace: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.BatchCalling {
    public var workspace: ElevenLabs.Path.V1.Convai.BatchCalling.Workspace { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.BatchCalling.Workspace {
    public func list(limit: Int64? = nil, lastDoc: String? = nil, agentId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceBatchCallsResponse {
        try await self.contract.v1.convai.batchCalling.workspace.list(ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace.Request.ListQuery(limit: limit, lastDoc: lastDoc, agentId: agentId))
    }
}
