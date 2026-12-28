import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.AudioIsolation {
    public struct History: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.AudioIsolation {
    public var history: ElevenLabs.Path.V1.AudioIsolation.History { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioIsolation.History {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, search: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAudioIsolationHistoryResponseModel {
        try await self.contract.v1.audioIsolation.history.list(ElevenLabsContracts3.V1.AudioIsolation.History.Request.ListQuery(pageSize: pageSize, page: page, search: search))
    }
}
