public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveCount: LiveCount.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLiveCountResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Analytics.LiveCount: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/analytics/live-count"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Analytics.LiveCount {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Analytics.LiveCount.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?
        public var agentIds: [String]?

        public init(agentId: String? = nil, agentIds: [String]? = nil) {
            self.agentId = agentId
            self.agentIds = agentIds
        }
    }
}
