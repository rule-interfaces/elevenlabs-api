public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.PronunciationDictionaries {
    public struct AddFromFile: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.PronunciationDictionaries {
    public var addFromFile: ElevenLabs.Path.V1.PronunciationDictionaries.AddFromFile { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.PronunciationDictionaries.AddFromFile {
    public func create(
        name: String,
        file: HTTP.Body.Multipart.File? = nil,
        description: String? = nil,
        workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create.Values.WorkspaceAccess? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddPronunciationDictionaryResponseModel {
        try await self.contract.v1.pronunciationDictionaries.addFromFile.create(
            ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromFile.Request.Create(name: name, file: file, description: description, workspaceAccess: workspaceAccess)
        )
    }
}
