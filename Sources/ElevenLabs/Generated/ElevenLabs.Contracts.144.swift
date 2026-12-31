public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct Holidays: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var holidays: ElevenLabs.Path.V1.Reception.Holidays { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Holidays {
    public func list(
        xiWorkspaceId: String,
        startUnix: Int64? = nil,
        endUnix: Int64? = nil,
        timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery.TimeOffType? = nil,
        resourceId: String? = nil,
        locationId: String? = nil
    ) async throws(ElevenLabs.Failure) -> [ElevenLabs.HolidayResponseModel] {
        try await self.contract.v1.reception.holidays.list(
            ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery(startUnix: startUnix, endUnix: endUnix, timeOffType: timeOffType, resourceId: resourceId, locationId: locationId),
            ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId)
        )
    }

    public func create(
        name: String,
        startDate: ElevenLabs.DateModel,
        endDate: ElevenLabs.DateModel,
        timeOffType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.TimeOffType,
        xiWorkspaceId: String,
        holidayType: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create.HolidayType? = nil,
        overrideHours: [ElevenLabs.TimeRangeModel]? = nil,
        resourceId: String? = nil,
        locationId: String? = nil,
        reason: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel {
        try await self.contract.v1.reception.holidays.create(
            ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Holidays.Request.Create(
                name: name,
                startDate: startDate,
                endDate: endDate,
                timeOffType: timeOffType,
                holidayType: holidayType,
                overrideHours: overrideHours,
                resourceId: resourceId,
                locationId: locationId,
                reason: reason
            )
        )
    }
}
