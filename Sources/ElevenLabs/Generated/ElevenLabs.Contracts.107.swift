public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types

extension ElevenLabs.Path.V1.Music {
    public struct Plan: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var plan: ElevenLabs.Path.V1.Music.Plan { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Plan {
    public func create(
        _ query: ElevenLabsContracts4.V1.Music.Plan.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.Music.Plan.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Music.Plan.Reply.Create {
        try await self.contract.v1.music.plan.create(query, request)
    }
}
