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

extension ElevenLabsContracts2.V1.Convai.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPhoneNumbersPageResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/v2/phone-numbers"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var search: String?
        public var label: String?
        public var phoneNumber: String?
        public var provider: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.Provider?
        public var supportsOutbound: Bool?
        public var agentId: String?
        public var branchId: String?
        public var sortBy: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortBy?
        public var sortDirection: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortDirection?
        public var cursor: String?

        public init(
            pageSize: Int64? = nil,
            search: String? = nil,
            label: String? = nil,
            phoneNumber: String? = nil,
            provider: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.Provider? = nil,
            supportsOutbound: Bool? = nil,
            agentId: String? = nil,
            branchId: String? = nil,
            sortBy: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortBy? = nil,
            sortDirection: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortDirection? = nil,
            cursor: String? = nil
        ) {
            self.pageSize = pageSize
            self.search = search
            self.label = label
            self.phoneNumber = phoneNumber
            self.provider = provider
            self.supportsOutbound = supportsOutbound
            self.agentId = agentId
            self.branchId = branchId
            self.sortBy = sortBy
            self.sortDirection = sortDirection
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twilio
        case sipTrunk = "sip_trunk"
        case exotel
    }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case label
        case phoneNumber = "phone_number"
    }
}

extension ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
