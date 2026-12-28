public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Flows.Template {
    public struct Run: Sendable {
        package let contract: ElevenLabsContracts.API
        package let templateId: String
        package let runId: String
    }
}

extension ElevenLabs.Path.V1.Flows.Template {
    public func run(_ runId: String) -> ElevenLabs.Path.V1.Flows.Template.Run { .init(contract: contract, templateId: templateId, runId: runId) }
}

extension ElevenLabs.Path.V1.Flows.Template.Run {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunResponse { try await self.contract.v1.flows.templates.runs.get(templateId: self.templateId, runId: self.runId) }
}
