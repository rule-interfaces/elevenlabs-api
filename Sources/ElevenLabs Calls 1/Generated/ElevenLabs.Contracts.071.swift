public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Dubbing {
    public struct Project: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Dubbing {
    public var project: ElevenLabs.Path.V1.Dubbing.Project { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Dubbing.Project {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        status: String? = nil,
        sortDirection: ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery.SortDirection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectListResponse {
        try await self.contract.v1.dubbing.project.list(ElevenLabsContracts3.V1.Dubbing.Project.Request.ListQuery(cursor: cursor, pageSize: pageSize, status: status, sortDirection: sortDirection))
    }

    public func create(
        file: HTTP.Body.Multipart.File? = nil,
        transcript: HTTP.Body.Multipart.File? = nil,
        sourceUrl: String? = nil,
        reference: String? = nil,
        sourceLanguage: String? = nil,
        modelId: String? = nil,
        keyterms: [String]? = nil,
        webhookIds: [String]? = nil,
        targetLanguage: String? = nil,
        priority: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingProjectResponse {
        try await self.contract.v1.dubbing.project.create(
            ElevenLabsContracts3.V1.Dubbing.Project.Request.Create(
                file: file,
                transcript: transcript,
                sourceUrl: sourceUrl,
                reference: reference,
                sourceLanguage: sourceLanguage,
                modelId: modelId,
                keyterms: keyterms,
                webhookIds: webhookIds,
                targetLanguage: targetLanguage,
                priority: priority
            )
        )
    }
}
