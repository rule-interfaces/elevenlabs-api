import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct File: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var file: ElevenLabs.Path.V1.Convai.KnowledgeBase.File { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.File {
    public func create(file: HTTP.Body.Multipart.File, name: String? = nil, parentFolderId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AddKnowledgeBaseResponseModel {
        try await self.contract.v1.convai.knowledgeBase.file.create(ElevenLabsContracts2.V1.Convai.KnowledgeBase.File.Request.Create(file: file, name: name, parentFolderId: parentFolderId))
    }
}
