public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Widget: Widget.Interface, Sendable {
        public protocol Interface {
            func get(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.Widget.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentEmbedResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Widget: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Widget.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "widget"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Widget.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Widget {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Widget.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var conversationSignature: String?

        public init(conversationSignature: String? = nil) {
            self.conversationSignature = conversationSignature
        }
    }
}
