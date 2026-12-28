public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Music {
    public struct Finetunes: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var finetunes: ElevenLabs.Path.V1.Music.Finetunes { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Finetunes {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Visibility? = nil,
        createdBy: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.CreatedBy? = nil,
        sort: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.Sort? = nil,
        sortDirection: ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery.SortDirection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetunePageResponseModel {
        try await self.contract.v1.music.finetunes.list(
            ElevenLabsContracts4.V1.Music.Finetunes.Request.ListQuery(cursor: cursor, pageSize: pageSize, visibility: visibility, createdBy: createdBy, sort: sort, sortDirection: sortDirection)
        )
    }

    public func create(
        name: String,
        primaryGenre: String,
        filesValue: [HTTP.Body.Multipart.File] = [],
        tags: [String]? = nil,
        visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.Visibility? = nil,
        modelId: ElevenLabsContracts4.V1.Music.Finetunes.Request.Create.Values.ModelId? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel {
        try await self.contract.v1.music.finetunes.create(
            ElevenLabsContracts4.V1.Music.Finetunes.Request.Create(name: name, primaryGenre: primaryGenre, filesValue: filesValue, tags: tags, visibility: visibility, modelId: modelId)
        )
    }
}
