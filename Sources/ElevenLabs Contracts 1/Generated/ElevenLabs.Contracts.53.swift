public import ElevenLabs_Types
public import ElevenLabs_Types_6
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
    public struct Resolve: Resolve.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Resolve: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations/resolve"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Resolve {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Resolve.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String
        public var reference: String

        public init(agentId: String, reference: String) {
            self.agentId = agentId
            self.reference = reference
        }
    }
}
