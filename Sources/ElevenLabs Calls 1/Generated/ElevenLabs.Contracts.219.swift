public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.V2 {
    public struct PhoneNumbers: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.V2 {
    public var phoneNumbers: ElevenLabs.Path.V1.Convai.V2.PhoneNumbers { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.V2.PhoneNumbers {
    public func list(
        pageSize: Int64? = nil,
        search: String? = nil,
        label: String? = nil,
        phoneNumber: String? = nil,
        provider: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.Provider? = nil,
        supportsOutbound: Bool? = nil,
        agentId: String? = nil,
        branchId: String? = nil,
        sortBy: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortBy? = nil,
        sortDirection: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortDirection? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPhoneNumbersPageResponseModel {
        try await self.contract.v1.convai.v2.phoneNumbers.list(
            ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery(
                pageSize: pageSize,
                search: search,
                label: label,
                phoneNumber: phoneNumber,
                provider: provider,
                supportsOutbound: supportsOutbound,
                agentId: agentId,
                branchId: branchId,
                sortBy: sortBy,
                sortDirection: sortDirection,
                cursor: cursor
            )
        )
    }
}
