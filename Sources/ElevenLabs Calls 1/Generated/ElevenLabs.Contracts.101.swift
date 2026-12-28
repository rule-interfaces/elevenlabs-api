public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Usage {
    public struct CharacterStats: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Usage {
    public var characterStats: ElevenLabs.Path.V1.Usage.CharacterStats { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Usage.CharacterStats {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        startUnix: Int64,
        endUnix: Int64,
        includeWorkspaceMetrics: Bool? = nil,
        breakdownType: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.BreakdownType? = nil,
        aggregationInterval: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.AggregationInterval? = nil,
        aggregationBucketSize: Int64? = nil,
        metric: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.Metric? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.UsageCharactersResponseModel {
        try await self.contract.v1.usage.characterStats.get(
            ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery(
                startUnix: startUnix,
                endUnix: endUnix,
                includeWorkspaceMetrics: includeWorkspaceMetrics,
                breakdownType: breakdownType,
                aggregationInterval: aggregationInterval,
                aggregationBucketSize: aggregationBucketSize,
                metric: metric
            )
        )
    }
}
