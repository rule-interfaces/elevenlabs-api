public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Flows.Template {
    public struct Runs: Sendable {
        package let contract: ElevenLabsContracts.API
        package let templateId: String
    }
}

extension ElevenLabs.Path.V1.Flows.Template {
    public var runs: ElevenLabs.Path.V1.Flows.Template.Runs { .init(contract: contract, templateId: templateId) }
}

extension ElevenLabs.Path.V1.Flows.Template.Runs {
    public func list(cursor: String? = nil, pageSize: Int64? = nil, versionId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunListResponse {
        try await self.contract.v1.flows.templates.runs.list(
            templateId: self.templateId,
            ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.ListQuery(cursor: cursor, pageSize: pageSize, versionId: versionId)
        )
    }

    public func create(
        inputs: [String: ElevenLabs.TemplateRunInput],
        versionId: String? = nil,
        webhook: ElevenLabs.WebhookTarget? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunResponse {
        try await self.contract.v1.flows.templates.runs.create(
            templateId: self.templateId,
            ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.Create(inputs: inputs, versionId: versionId, webhook: webhook)
        )
    }
}
