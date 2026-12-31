import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_6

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
        conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput,
        enableVersioning: Bool? = nil,
        platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel? = nil,
        workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
        name: String? = nil,
        tags: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentResponseModel {
        try await self.contract.v1.convai.agents.create.create(
            ElevenLabsContracts1.V1.Convai.Agents.Create.Request.CreateQuery(enableVersioning: enableVersioning),
            ElevenLabsContracts1.V1.Convai.Agents.Create.Request.Create(conversationConfig: conversationConfig, platformSettings: platformSettings, workflow: workflow, name: name, tags: tags)
        )
    }
}
