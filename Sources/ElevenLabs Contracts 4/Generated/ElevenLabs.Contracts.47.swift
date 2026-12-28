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

extension ElevenLabsContracts4.V1.Support {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Requesters: Requesters.Interface, Sendable {
        public protocol Interface {
            var sync: ElevenLabsContracts4.V1.Support.Requesters.Sync { get }
            func list(_ query: ElevenLabsContracts4.V1.Support.Requesters.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketRequesterResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Support.Requesters: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Support.Requesters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/support/requesters"
        HTTP.Query.form(ElevenLabsContracts4.V1.Support.Requesters.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Support.Requesters {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Support.Requesters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
        public var pageSize: Int64?
        public var cursor: String?

        public init(ids: [String]? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.ids = ids
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
