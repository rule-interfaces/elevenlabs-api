public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct Users: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var users: ElevenLabs.Path.V1.Convai.Users { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Users {
    public func list(
        agentId: String? = nil,
        branchId: String? = nil,
        callStartBeforeUnix: Int64? = nil,
        callStartAfterUnix: Int64? = nil,
        search: String? = nil,
        pageSize: Int64? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortBy? = nil,
        sortDirection: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortDirection? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationUsersPageResponseModel {
        try await self.contract.v1.convai.users.list(
            ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery(
                agentId: agentId,
                branchId: branchId,
                callStartBeforeUnix: callStartBeforeUnix,
                callStartAfterUnix: callStartAfterUnix,
                search: search,
                pageSize: pageSize,
                sortBy: sortBy,
                sortDirection: sortDirection,
                cursor: cursor
            )
        )
    }
}
