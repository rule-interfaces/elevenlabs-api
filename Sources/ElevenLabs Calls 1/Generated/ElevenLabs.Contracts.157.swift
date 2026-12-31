import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Convai.Agents {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let agentId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Agents {
    public func callAsFunction(_ agentId: String) -> ElevenLabs.Path.V1.Convai.Agents.Item { .init(contract: contract, agentId: agentId) }
}

extension ElevenLabs.Path.V1.Convai.Agents.Item {
    public func get(versionId: String? = nil, branchId: String? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentResponseModel {
        try await self.contract.v1.convai.agents.get(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Request.GetQuery(versionId: versionId, branchId: branchId, includeProcedureGeneratedWorkflowElements: includeProcedureGeneratedWorkflowElements)
        )
    }

    public func update(
        enableVersioningIfNotEnabled: Bool? = nil,
        branchId: String? = nil,
        includeProcedureGeneratedWorkflowElements: Bool? = nil,
        conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput? = nil,
        platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel? = nil,
        workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
        name: String? = nil,
        tags: [String]? = nil,
        versionDescription: String? = nil,
        procedures: [String: ElevenLabs.ProcedureVersionRef]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentResponseModel {
        try await self.contract.v1.convai.agents.update(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Request.UpdateQuery(
                enableVersioningIfNotEnabled: enableVersioningIfNotEnabled,
                branchId: branchId,
                includeProcedureGeneratedWorkflowElements: includeProcedureGeneratedWorkflowElements
            ),
            ElevenLabsContracts1.V1.Convai.Agents.Request.Update(
                conversationConfig: conversationConfig,
                platformSettings: platformSettings,
                workflow: workflow,
                name: name,
                tags: tags,
                versionDescription: versionDescription,
                procedures: procedures
            )
        )
    }

    public func delete(force: Bool? = nil) async throws(ElevenLabs.Failure) {
        _ = try await self.contract.v1.convai.agents.delete(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Request.DeleteQuery(force: force))
    }

    public func avatar(avatarFile: HTTP.Body.Multipart.File) async throws(ElevenLabs.Failure) -> ElevenLabs.PostAgentAvatarResponseModel {
        try await self.contract.v1.convai.agents.avatar(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Request.Avatar(avatarFile: avatarFile))
    }

    public func duplicate(name: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentResponseModel {
        try await self.contract.v1.convai.agents.duplicate(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Request.Duplicate(name: name))
    }

    public func runTests(
        tests: [ElevenLabs.SingleTestRunRequestModel],
        name: String? = nil,
        agentConfigOverride: ElevenLabs.AdhocAgentConfigOverrideForTestRequestModel? = nil,
        branchId: String? = nil,
        repeatCount: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTestSuiteInvocationResponseModel {
        try await self.contract.v1.convai.agents.runTests(
            agentId: self.agentId,
            ElevenLabsContracts1.V1.Convai.Agents.Request.RunTests(tests: tests, name: name, agentConfigOverride: agentConfigOverride, branchId: branchId, repeatCount: repeatCount)
        )
    }

    public func deleteReply(force: Bool? = nil) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v1.convai.agents.delete(agentId: self.agentId, ElevenLabsContracts1.V1.Convai.Agents.Request.DeleteQuery(force: force))
    }
}
