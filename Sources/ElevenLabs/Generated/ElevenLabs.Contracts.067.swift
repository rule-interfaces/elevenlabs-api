public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct SourceFileUrl: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var sourceFileUrl: ElevenLabs.Path.V1.Convai.Documentation.SourceFileUrl { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.SourceFileUrl {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseSourceFileUrlResponseModel {
        try await self.contract.v1.convai.knowledgeBase.sourceFileUrl.get(documentationId: self.documentationId)
    }
}
