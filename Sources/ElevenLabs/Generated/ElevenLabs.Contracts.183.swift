public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Reception {
    public struct Service: Sendable {
        package let contract: ElevenLabsContracts.API
        package let serviceId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func service(_ serviceId: String) -> ElevenLabs.Path.V1.Reception.Service { .init(contract: contract, serviceId: serviceId) }
}

extension ElevenLabs.Path.V1.Reception.Service {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionService {
        try await self.contract.v1.reception.services.get(serviceId: self.serviceId, ElevenLabsContracts5.V1.Reception.Services.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Services.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse {
        try await self.contract.v1.reception.services.replace(serviceId: self.serviceId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.services.delete(serviceId: self.serviceId, ElevenLabsContracts5.V1.Reception.Services.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func confirmUpdate(
        _ query: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Services.Request.ConfirmUpdate
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionServiceUpdateResponse {
        try await self.contract.v1.reception.services.confirmUpdate(serviceId: self.serviceId, query, headers, request)
    }
}
