public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct Tool: Sendable {
        package let contract: ElevenLabsContracts.API
        package let toolId: String
    }
}

extension ElevenLabs.Path.V1.Convai {
    public func tool(_ toolId: String) -> ElevenLabs.Path.V1.Convai.Tool { .init(contract: contract, toolId: toolId) }
}

extension ElevenLabs.Path.V1.Convai.Tool {
    public func get(environment: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel {
        try await self.contract.v1.convai.tools.get(toolId: self.toolId, ElevenLabsContracts2.V1.Convai.Tools.Request.GetQuery(environment: environment))
    }

    public func update(
        toolConfig: ElevenLabsContracts2.V1.Convai.Tools.Request.Update.ToolConfig,
        responseMocks: [ElevenLabs.ToolResponseMockConfigInput]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ToolResponseModel {
        try await self.contract.v1.convai.tools.update(toolId: self.toolId, ElevenLabsContracts2.V1.Convai.Tools.Request.Update(toolConfig: toolConfig, responseMocks: responseMocks))
    }

    public func delete(force: Bool? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.convai.tools.delete(toolId: self.toolId, ElevenLabsContracts2.V1.Convai.Tools.Request.DeleteQuery(force: force))
    }
}
