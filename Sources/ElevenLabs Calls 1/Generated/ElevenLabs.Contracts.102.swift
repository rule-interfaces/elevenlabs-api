public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1 {
    public struct PronunciationDictionaries: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var pronunciationDictionaries: ElevenLabs.Path.V1.PronunciationDictionaries { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.PronunciationDictionaries {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        sort: ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery.Sort? = nil,
        sortDirection: String? = nil,
        includeArchived: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionariesMetadataResponseModel {
        try await self.contract.v1.pronunciationDictionaries.list(
            ElevenLabsContracts4.V1.PronunciationDictionaries.Request.ListQuery(cursor: cursor, pageSize: pageSize, sort: sort, sortDirection: sortDirection, includeArchived: includeArchived)
        )
    }
}
