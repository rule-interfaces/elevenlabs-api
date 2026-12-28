public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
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
        _ query: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListQuery,
        _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.ListHeaders
    ) async throws(ElevenLabs.Failure) -> [ElevenLabs.HolidayResponseModel] {
        try await self.contract.v1.reception.holidays.list(query, headers)
    }

    public func create(
        _ headers: ElevenLabsContracts5.V1.Reception.Holidays.Request.CreateHeaders,
        _ request: ElevenLabsContracts5.V1.Reception.Holidays.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.HolidayResponseModel {
        try await self.contract.v1.reception.holidays.create(headers, request)
    }
}
