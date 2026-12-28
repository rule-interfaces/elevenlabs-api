public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.Support.Requesters.Sync {
    public struct Slack: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support.Requesters.Sync {
    public var slack: ElevenLabs.Path.V1.Support.Requesters.Sync.Slack { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Support.Requesters.Sync.Slack {
    public func create(integrationConnectionId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SyncSlackRequestersResponse {
        try await self.contract.v1.support.requesters.sync.slack.create(ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request.Create(integrationConnectionId: integrationConnectionId))
    }
}
