public import ElevenLabs_Calls_1
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V2 {
    public struct Voices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V2 {
    public var voices: ElevenLabs.Path.V2.Voices { .init(contract: contract) }
}

extension ElevenLabs.Path.V2.Voices {
    public func list(
        nextPageToken: String? = nil,
        pageSize: Int64? = nil,
        search: String? = nil,
        sort: String? = nil,
        sortDirection: String? = nil,
        voiceType: String? = nil,
        category: String? = nil,
        fineTuningState: String? = nil,
        collectionId: String? = nil,
        gender: String? = nil,
        age: String? = nil,
        language: [String]? = nil,
        accent: String? = nil,
        useCases: [String]? = nil,
        minNoticePeriodDays: Int64? = nil,
        includeCustomRates: Bool? = nil,
        includeLiveModerated: Bool? = nil,
        highQuality: Bool? = nil,
        includeTotalCount: Bool? = nil,
        voiceIds: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoicesV2ResponseModel {
        try await self.contract.v2.voices.list(
            ElevenLabsContracts.API.V2.Voices.Request.ListQuery(
                nextPageToken: nextPageToken,
                pageSize: pageSize,
                search: search,
                sort: sort,
                sortDirection: sortDirection,
                voiceType: voiceType,
                category: category,
                fineTuningState: fineTuningState,
                collectionId: collectionId,
                gender: gender,
                age: age,
                language: language,
                accent: accent,
                useCases: useCases,
                minNoticePeriodDays: minNoticePeriodDays,
                includeCustomRates: includeCustomRates,
                includeLiveModerated: includeLiveModerated,
                highQuality: highQuality,
                includeTotalCount: includeTotalCount,
                voiceIds: voiceIds
            )
        )
    }
}
