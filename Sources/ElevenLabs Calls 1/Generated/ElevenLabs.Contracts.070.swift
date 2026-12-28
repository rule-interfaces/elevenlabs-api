public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct Dubbing: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var dubbing: ElevenLabs.Path.V1.Dubbing { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Dubbing {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        dubbingStatus: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatus? = nil,
        dubbingStatuses: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatuses]? = nil,
        dubbingModels: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingModels]? = nil,
        targetLanguageCodes: [String]? = nil,
        creationSources: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.CreationSources]? = nil,
        filterByCreator: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.FilterByCreator? = nil,
        orderBy: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderBy? = nil,
        orderDirection: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderDirection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingMetadataPageResponseModel {
        try await self.contract.v1.dubbing.list(
            ElevenLabsContracts3.V1.Dubbing.Request.ListQuery(
                cursor: cursor,
                pageSize: pageSize,
                dubbingStatus: dubbingStatus,
                dubbingStatuses: dubbingStatuses,
                dubbingModels: dubbingModels,
                targetLanguageCodes: targetLanguageCodes,
                creationSources: creationSources,
                filterByCreator: filterByCreator,
                orderBy: orderBy,
                orderDirection: orderDirection
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        file: HTTP.Body.Multipart.File? = nil,
        csvFile: HTTP.Body.Multipart.File? = nil,
        foregroundAudioFile: HTTP.Body.Multipart.File? = nil,
        backgroundAudioFile: HTTP.Body.Multipart.File? = nil,
        name: String? = nil,
        sourceUrl: String? = nil,
        sourceLang: String? = nil,
        targetLang: String? = nil,
        targetAccent: String? = nil,
        numSpeakers: Int64? = nil,
        watermark: Bool? = nil,
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        highestResolution: Bool? = nil,
        dropBackgroundAudio: Bool? = nil,
        useProfanityFilter: Bool? = nil,
        dubbingStudio: Bool? = nil,
        disableVoiceCloning: Bool? = nil,
        mode: ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode? = nil,
        csvFps: Double? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.DoDubbingResponseModel {
        try await self.contract.v1.dubbing.create(
            ElevenLabsContracts3.V1.Dubbing.Request.Create(
                file: file,
                csvFile: csvFile,
                foregroundAudioFile: foregroundAudioFile,
                backgroundAudioFile: backgroundAudioFile,
                name: name,
                sourceUrl: sourceUrl,
                sourceLang: sourceLang,
                targetLang: targetLang,
                targetAccent: targetAccent,
                numSpeakers: numSpeakers,
                watermark: watermark,
                startTime: startTime,
                endTime: endTime,
                highestResolution: highestResolution,
                dropBackgroundAudio: dropBackgroundAudio,
                useProfanityFilter: useProfanityFilter,
                dubbingStudio: dubbingStudio,
                disableVoiceCloning: disableVoiceCloning,
                mode: mode,
                csvFps: csvFps
            )
        )
    }
}
