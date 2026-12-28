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

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.KnowledgeBaseContentSearchResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base/search"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var pageSize: Int64?
        public var types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.Types]?
        public var cursor: String?

        public init(query: String, pageSize: Int64? = nil, types: [ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.Types]? = nil, cursor: String? = nil) {
            self.query = query
            self.pageSize = pageSize
            self.types = types
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Search.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case file
        case url
        case text
        case folder
    }
}
