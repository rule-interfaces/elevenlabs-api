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

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var findByIdentity: ElevenLabsContracts1.V1.Convai.Users.FindByIdentity { get }
            func list(_ query: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationUsersPageResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Users: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/users"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Users {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: String?
        public var branchId: String?
        public var callStartBeforeUnix: Int64?
        public var callStartAfterUnix: Int64?
        public var search: String?
        public var pageSize: Int64?
        public var sortBy: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortBy?
        public var sortDirection: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortDirection?
        public var cursor: String?

        public init(
            agentId: String? = nil,
            branchId: String? = nil,
            callStartBeforeUnix: Int64? = nil,
            callStartAfterUnix: Int64? = nil,
            search: String? = nil,
            pageSize: Int64? = nil,
            sortBy: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortBy? = nil,
            sortDirection: ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortDirection? = nil,
            cursor: String? = nil
        ) {
            self.agentId = agentId
            self.branchId = branchId
            self.callStartBeforeUnix = callStartBeforeUnix
            self.callStartAfterUnix = callStartAfterUnix
            self.search = search
            self.pageSize = pageSize
            self.sortBy = sortBy
            self.sortDirection = sortDirection
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case lastContactUnixSecs = "last_contact_unix_secs"
        case conversationCount = "conversation_count"
        case averageSentimentScore = "average_sentiment_score"
    }
}

extension ElevenLabsContracts1.V1.Convai.Users.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
