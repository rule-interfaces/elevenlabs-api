public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Support {
    public struct Requesters: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support {
    public var requesters: ElevenLabs.Path.V1.Support.Requesters { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Support.Requesters {
    public func list(ids: [String]? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketRequesterResponse {
        try await self.contract.v1.support.requesters.list(ElevenLabsContracts4.V1.Support.Requesters.Request.ListQuery(ids: ids, pageSize: pageSize, cursor: cursor))
    }
}
