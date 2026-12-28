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

extension ElevenLabsContracts1.V1.Convai.Conversation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetSignedUrl: GetSignedUrl.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ConversationSignedUrlResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversation/get-signed-url"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String
        public var includeConversationId: Bool?
        public var branchId: String?
        public var versionId: String?
        public var environment: String?
        public var debugEventsRequest: Bool?

        public init(agentId: String, includeConversationId: Bool? = nil, branchId: String? = nil, versionId: String? = nil, environment: String? = nil, debugEventsRequest: Bool? = nil) {
            self.agentId = agentId
            self.includeConversationId = includeConversationId
            self.branchId = branchId
            self.versionId = versionId
            self.environment = environment
            self.debugEventsRequest = debugEventsRequest
        }
    }
}
