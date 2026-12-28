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
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            func list(agentId: String, _ query: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTopicsResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "topics"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var sortBy: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortBy?
        public var sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortDirection?
        public var fromUnixSecs: Int64?
        public var toUnixSecs: Int64?
        public var includeEvaluationCriteria: Bool?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortBy? = nil,
            sortDirection: ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortDirection? = nil,
            fromUnixSecs: Int64? = nil,
            toUnixSecs: Int64? = nil,
            includeEvaluationCriteria: Bool? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.sortBy = sortBy
            self.sortDirection = sortDirection
            self.fromUnixSecs = fromUnixSecs
            self.toUnixSecs = toUnixSecs
            self.includeEvaluationCriteria = includeEvaluationCriteria
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversations
        case sentiment
        case successRate = "success_rate"
        case frustration
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Topics.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
