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

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SmartSearch: SmartSearch.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.MessagesSearchResponse
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/conversations/messages/smart-search"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Messages.SmartSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var textQuery: String
        public var agentId: String?
        public var branchId: String?
        public var pageSize: Int64?
        public var cursor: String?

        public init(textQuery: String, agentId: String? = nil, branchId: String? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.textQuery = textQuery
            self.agentId = agentId
            self.branchId = branchId
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
