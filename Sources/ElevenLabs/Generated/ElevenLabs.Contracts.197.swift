public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Holiday: Sendable {
        package let contract: ElevenLabsContracts.API
        package let holidayId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func holiday(_ holidayId: String) -> ElevenLabs.Path.V1.Reception.Holiday { .init(contract: contract, holidayId: holidayId) }
}

extension ElevenLabs.Path.V1.Reception.Holiday {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel {
        try await self.contract.v1.reception.holidays.get(holidayId: self.holidayId, ElevenLabsContracts5.V1.Reception.Holidays.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel {
        try await self.contract.v1.reception.holidays.replace(holidayId: self.holidayId, headers, request)
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.holidays.delete(holidayId: self.holidayId, ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
