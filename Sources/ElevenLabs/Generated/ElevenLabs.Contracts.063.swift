public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct UpdateFile: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var updateFile: ElevenLabs.Path.V1.Convai.Documentation.UpdateFile { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.UpdateFile {
    public func update(file: HTTP.Body.Multipart.File) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Reply.Update {
        try await self.contract.v1.convai.knowledgeBase.updateFile.update(documentationId: self.documentationId, ElevenLabsContracts2.V1.Convai.KnowledgeBase.UpdateFile.Request.Update(file: file))
    }
}
