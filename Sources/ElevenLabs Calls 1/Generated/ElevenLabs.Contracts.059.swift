public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Studio {
    public struct Projects: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Studio {
    public var projects: ElevenLabs.Path.V1.Studio.Projects { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Studio.Projects {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.GetProjectsResponseModel { try await self.contract.v1.studio.projects.list() }

    public func create(
        name: String,
        fromDocument: HTTP.Body.Multipart.File? = nil,
        defaultTitleVoiceId: String? = nil,
        defaultParagraphVoiceId: String? = nil,
        defaultModelId: String? = nil,
        fromUrl: String? = nil,
        fromContentJson: String? = nil,
        qualityPreset: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset? = nil,
        title: String? = nil,
        author: String? = nil,
        description: String? = nil,
        genres: [String]? = nil,
        targetAudience: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience? = nil,
        language: String? = nil,
        contentType: String? = nil,
        originalPublicationDate: String? = nil,
        matureContent: Bool? = nil,
        isbnNumber: String? = nil,
        acxVolumeNormalization: Bool? = nil,
        volumeNormalization: Bool? = nil,
        pronunciationDictionaryLocators: [String]? = nil,
        callbackUrl: String? = nil,
        fiction: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization? = nil,
        autoConvert: Bool? = nil,
        autoAssignVoices: Bool? = nil,
        sourceType: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType? = nil,
        voiceSettings: [String]? = nil,
        createPublishingRead: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddProjectResponseModel {
        try await self.contract.v1.studio.projects.create(
            ElevenLabsContracts3.V1.Studio.Projects.Request.Create(
                name: name,
                fromDocument: fromDocument,
                defaultTitleVoiceId: defaultTitleVoiceId,
                defaultParagraphVoiceId: defaultParagraphVoiceId,
                defaultModelId: defaultModelId,
                fromUrl: fromUrl,
                fromContentJson: fromContentJson,
                qualityPreset: qualityPreset,
                title: title,
                author: author,
                description: description,
                genres: genres,
                targetAudience: targetAudience,
                language: language,
                contentType: contentType,
                originalPublicationDate: originalPublicationDate,
                matureContent: matureContent,
                isbnNumber: isbnNumber,
                acxVolumeNormalization: acxVolumeNormalization,
                volumeNormalization: volumeNormalization,
                pronunciationDictionaryLocators: pronunciationDictionaryLocators,
                callbackUrl: callbackUrl,
                fiction: fiction,
                applyTextNormalization: applyTextNormalization,
                autoConvert: autoConvert,
                autoAssignVoices: autoAssignVoices,
                sourceType: sourceType,
                voiceSettings: voiceSettings,
                createPublishingRead: createPublishingRead
            )
        )
    }
}
