import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Studio {
    public struct Project: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.Studio {
    public func project(_ projectId: String) -> ElevenLabs.Path.V1.Studio.Project { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.Studio.Project {
    public func pronunciationDictionaries(
        pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorDBModel],
        invalidateAffectedText: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreatePronunciationDictionaryResponseModel {
        try await self.contract.v1.studio.projects.pronunciationDictionaries(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Studio.Projects.Request.PronunciationDictionaries(pronunciationDictionaryLocators: pronunciationDictionaryLocators, invalidateAffectedText: invalidateAffectedText)
        )
    }

    public func get(shareId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectExtendedResponseModel {
        try await self.contract.v1.studio.projects.get(projectId: self.projectId, ElevenLabsContracts3.V1.Studio.Projects.Request.GetQuery(shareId: shareId))
    }

    public func update(
        name: String,
        defaultTitleVoiceId: String,
        defaultParagraphVoiceId: String,
        title: String? = nil,
        author: String? = nil,
        isbnNumber: String? = nil,
        volumeNormalization: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.EditProjectResponseModel {
        try await self.contract.v1.studio.projects.update(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Studio.Projects.Request.Update(
                name: name,
                defaultTitleVoiceId: defaultTitleVoiceId,
                defaultParagraphVoiceId: defaultParagraphVoiceId,
                title: title,
                author: author,
                isbnNumber: isbnNumber,
                volumeNormalization: volumeNormalization
            )
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteProjectResponseModel { try await self.contract.v1.studio.projects.delete(projectId: self.projectId) }

    public func content(
        fromDocument: HTTP.Body.Multipart.File? = nil,
        fromUrl: String? = nil,
        fromContentJson: String? = nil,
        autoConvert: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.EditProjectResponseModel {
        try await self.contract.v1.studio.projects.content(
            projectId: self.projectId,
            ElevenLabsContracts3.V1.Studio.Projects.Request.Content(fromDocument: fromDocument, fromUrl: fromUrl, fromContentJson: fromContentJson, autoConvert: autoConvert)
        )
    }

    public func convert(regenerateOutdated: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvertProjectResponseModel {
        try await self.contract.v1.studio.projects.convert(projectId: self.projectId, ElevenLabsContracts3.V1.Studio.Projects.Request.ConvertQuery(regenerateOutdated: regenerateOutdated))
    }
}
