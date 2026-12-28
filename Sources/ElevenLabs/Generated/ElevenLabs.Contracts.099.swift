public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Support {
    public struct Tags: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support {
    public var tags: ElevenLabs.Path.V1.Support.Tags { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Support.Tags {
    public func list(
        ids: [String]? = nil,
        includeArchived: Bool? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketTagResponse {
        try await self.contract.v1.support.tags.list(ElevenLabsContracts4.V1.Support.Tags.Request.ListQuery(ids: ids, includeArchived: includeArchived, pageSize: pageSize, cursor: cursor))
    }

    public func create(name: String) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketTagResponse {
        try await self.contract.v1.support.tags.create(ElevenLabsContracts4.V1.Support.Tags.Request.Create(name: name))
    }
}
