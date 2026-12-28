public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Convai.Documentation {
    public struct Content: Sendable {
        package let contract: ElevenLabsContracts.API
        package let documentationId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Documentation {
    public var content: ElevenLabs.Path.V1.Convai.Documentation.Content { .init(contract: contract, documentationId: documentationId) }
}

extension ElevenLabs.Path.V1.Convai.Documentation.Content {
    public func get() async throws(ElevenLabs.Failure) -> String { try await self.contract.v1.convai.knowledgeBase.content.get(documentationId: self.documentationId) }
}
