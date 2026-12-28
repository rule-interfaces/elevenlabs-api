public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Support.Requesters.Sync {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slack: Slack.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.SyncSlackRequestersResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/support/requesters/sync/slack"
        HTTP.Body.json(ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Support.Requesters.Sync.Slack.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var integrationConnectionId: String

        public init(integrationConnectionId: String) {
            self.integrationConnectionId = integrationConnectionId
        }
    }
}
