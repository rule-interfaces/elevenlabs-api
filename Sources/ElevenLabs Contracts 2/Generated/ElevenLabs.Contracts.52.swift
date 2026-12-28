public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceConfigResponse
            func replace(_ request: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request.Replace) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceConfigResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/config"
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/convai/outbound-campaigns/config"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request.Replace.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: ElevenLabs.CampaignConfigInput
        public var expectedVersion: Int64?

        public init(config: ElevenLabs.CampaignConfigInput, expectedVersion: Int64? = nil) {
            self.config = config
            self.expectedVersion = expectedVersion
        }
    }
}
