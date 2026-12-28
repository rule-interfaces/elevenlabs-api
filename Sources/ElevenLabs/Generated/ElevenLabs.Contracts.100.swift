public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Support {
    public struct SlaPolicies: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support {
    public var slaPolicies: ElevenLabs.Path.V1.Support.SlaPolicies { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Support.SlaPolicies {
    public func list(includeArchived: Bool? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketSLAPolicyResponse {
        try await self.contract.v1.support.slaPolicies.list(ElevenLabsContracts4.V1.Support.SlaPolicies.Request.ListQuery(includeArchived: includeArchived, pageSize: pageSize, cursor: cursor))
    }

    public func create(name: String, targets: [ElevenLabs.TicketSLAPolicyTargetInput], description: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.TicketSLAPolicyResponse {
        try await self.contract.v1.support.slaPolicies.create(ElevenLabsContracts4.V1.Support.SlaPolicies.Request.Create(name: name, targets: targets, description: description))
    }
}
