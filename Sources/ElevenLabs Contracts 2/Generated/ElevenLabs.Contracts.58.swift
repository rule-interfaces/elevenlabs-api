public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            func list(
                campaignId: String,
                _ query: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.CampaignCallsResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/outbound-campaigns/campaigns"
        \.campaignId
        "calls"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var leadId: String?
        public var status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Status?
        public var callResult: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.CallResult]?
        public var stage: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Stage?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            leadId: String? = nil,
            status: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Status? = nil,
            callResult: [ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.CallResult]? = nil,
            stage: ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Stage? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.leadId = leadId
            self.status = status
            self.callResult = callResult
            self.stage = stage
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.CallResult {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery.Stage {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case submitted
        case completed
        case cancelled
        case attention
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery {
    public enum CallResult: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case answered
        case voicemail
        case busy
        case noAnswer = "no_answer"
        case failed
    }
}

extension ElevenLabsContracts2.V1.Convai.OutboundCampaigns.Campaigns.Calls.Request.ListQuery {
    public enum Stage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case read
        case replied
        case failed
    }
}
