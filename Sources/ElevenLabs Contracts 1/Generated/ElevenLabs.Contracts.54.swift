public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            func get(
                conversationId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationSummaryResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Summary: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Summary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations"
        \.conversationId
        "summary"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Summary {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Summary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxMessages: Int64?

        public init(maxMessages: Int64? = nil) {
            self.maxMessages = maxMessages
        }
    }
}
