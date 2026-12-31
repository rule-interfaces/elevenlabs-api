import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct SimilarVoices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var similarVoices: ElevenLabs.Path.V1.SimilarVoices { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SimilarVoices {
    public func create(
        category: String? = nil,
        gender: String? = nil,
        age: String? = nil,
        useCases: [String]? = nil,
        minNoticePeriodDays: Int64? = nil,
        includeCustomRates: Bool? = nil,
        includeLiveModerated: Bool? = nil,
        ownerId: String? = nil,
        audioFile: HTTP.Body.Multipart.File? = nil,
        similarityThreshold: Double? = nil,
        topK: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLibraryVoicesResponseModel {
        try await self.contract.v1.similarVoices.create(
            ElevenLabsContracts4.V1.SimilarVoices.Request.CreateQuery(
                category: category,
                gender: gender,
                age: age,
                useCases: useCases,
                minNoticePeriodDays: minNoticePeriodDays,
                includeCustomRates: includeCustomRates,
                includeLiveModerated: includeLiveModerated,
                ownerId: ownerId
            ),
            ElevenLabsContracts4.V1.SimilarVoices.Request.Create(audioFile: audioFile, similarityThreshold: similarityThreshold, topK: topK)
        )
    }
}
