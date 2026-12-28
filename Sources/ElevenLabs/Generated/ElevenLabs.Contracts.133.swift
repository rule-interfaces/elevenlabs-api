public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Flows {
    public struct Template: Sendable {
        package let contract: ElevenLabsContracts.API
        package let templateId: String
    }
}

extension ElevenLabs.Path.V1.Flows {
    public func template(_ templateId: String) -> ElevenLabs.Path.V1.Flows.Template { .init(contract: contract, templateId: templateId) }
}

extension ElevenLabs.Path.V1.Flows.Template {
    public func get(versionsPerTemplate: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateSummary {
        try await self.contract.v1.flows.templates.get(templateId: self.templateId, ElevenLabsContracts5.V1.Flows.Templates.Request.GetQuery(versionsPerTemplate: versionsPerTemplate))
    }
}
