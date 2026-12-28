public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Support {
    public struct Tag: Sendable {
        package let contract: ElevenLabsContracts.API
        package let tagId: String
    }
}

extension ElevenLabs.Path.V1.Support {
    public func tag(_ tagId: String) -> ElevenLabs.Path.V1.Support.Tag { .init(contract: contract, tagId: tagId) }
}

extension ElevenLabs.Path.V1.Support.Tag {
    public func update(name: String? = nil, archived: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketTagResponse {
        try await self.contract.v1.support.tags.update(tagId: self.tagId, ElevenLabsContracts4.V1.Support.Tags.Request.Update(name: name, archived: archived))
    }
}
