import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1 {
    public struct SharedVoices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var sharedVoices: ElevenLabs.Path.V1.SharedVoices { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SharedVoices {
    public func list(
        pageSize: Int64? = nil,
        category: String? = nil,
        gender: String? = nil,
        age: String? = nil,
        accent: String? = nil,
        language: String? = nil,
        locale: String? = nil,
        search: String? = nil,
        useCases: [String]? = nil,
        descriptives: [String]? = nil,
        featured: Bool? = nil,
        minNoticePeriodDays: Int64? = nil,
        includeCustomRates: Bool? = nil,
        includeLiveModerated: Bool? = nil,
        readerAppEnabled: Bool? = nil,
        ownerId: String? = nil,
        sort: String? = nil,
        page: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLibraryVoicesResponseModel {
        try await self.contract.v1.sharedVoices.list(
            ElevenLabsContracts4.V1.SharedVoices.Request.ListQuery(
                pageSize: pageSize,
                category: category,
                gender: gender,
                age: age,
                accent: accent,
                language: language,
                locale: locale,
                search: search,
                useCases: useCases,
                descriptives: descriptives,
                featured: featured,
                minNoticePeriodDays: minNoticePeriodDays,
                includeCustomRates: includeCustomRates,
                includeLiveModerated: includeLiveModerated,
                readerAppEnabled: readerAppEnabled,
                ownerId: ownerId,
                sort: sort,
                page: page
            )
        )
    }
}
