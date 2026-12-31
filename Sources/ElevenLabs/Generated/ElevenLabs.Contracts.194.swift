public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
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
        xiWorkspaceId: String,
        name: String? = nil,
        startDate: ElevenLabs.DateModel? = nil,
        endDate: ElevenLabs.DateModel? = nil,
        holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.HolidayType? = nil,
        overrideHours: [ElevenLabs.TimeRangeModel]? = nil,
        timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace.TimeOffType? = nil,
        resourceId: String? = nil,
        locationId: String? = nil,
        reason: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel {
        try await self.contract.v1.reception.holidays.replace(
            holidayId: self.holidayId,
            ElevenLabsContracts5.V1.Reception.Holidays.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Holidays.Request.Replace(
                name: name,
                startDate: startDate,
                endDate: endDate,
                holidayType: holidayType,
                overrideHours: overrideHours,
                timeOffType: timeOffType,
                resourceId: resourceId,
                locationId: locationId,
                reason: reason
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.holidays.delete(holidayId: self.holidayId, ElevenLabsContracts5.V1.Reception.Holidays.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
