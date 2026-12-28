public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.Settings {
    public struct Dashboard: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Settings {
    public var dashboard: ElevenLabs.Path.V1.Convai.Settings.Dashboard { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Settings.Dashboard {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAIDashboardSettingsResponseModel { try await self.contract.v1.convai.settings.dashboard.get() }

    public func update(
        charts: [ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.Charts]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAIDashboardSettingsResponseModel {
        try await self.contract.v1.convai.settings.dashboard.update(ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update(charts: charts))
    }
}
