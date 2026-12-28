public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Flows {
    public struct Templates: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Flows {
    public var templates: ElevenLabs.Path.V1.Flows.Templates { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Flows.Templates {
    public func list(cursor: String? = nil, pageSize: Int64? = nil, versionsPerTemplate: Int64? = nil, search: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateListResponse {
        try await self.contract.v1.flows.templates.list(
            ElevenLabsContracts5.V1.Flows.Templates.Request.ListQuery(cursor: cursor, pageSize: pageSize, versionsPerTemplate: versionsPerTemplate, search: search)
        )
    }
}
