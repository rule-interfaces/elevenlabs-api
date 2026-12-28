public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Services: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var services: ElevenLabs.Path.V1.Reception.Services { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Services {
    public func list(
        _ query: ElevenLabsContracts5.V1.Reception.Services.Request.ListQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ListHeaders
    ) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionService] {
        try await self.contract.v1.reception.services.list(query, headers)
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Services.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService {
        try await self.contract.v1.reception.services.create(headers, request)
    }
}
