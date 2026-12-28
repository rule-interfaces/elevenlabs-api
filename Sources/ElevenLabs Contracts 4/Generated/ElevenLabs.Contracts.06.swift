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

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedVoices: SharedVoices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.SharedVoices.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLibraryVoicesResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.SharedVoices: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SharedVoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/shared-voices"
        HTTP.Query.form(ElevenLabsContracts4.V1.SharedVoices.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.SharedVoices {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.SharedVoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var category: String?
        public var gender: String?
        public var age: String?
        public var accent: String?
        public var language: String?
        public var locale: String?
        public var search: String?
        public var useCases: [String]?
        public var descriptives: [String]?
        public var featured: Bool?
        public var minNoticePeriodDays: Int64?
        public var includeCustomRates: Bool?
        public var includeLiveModerated: Bool?
        public var readerAppEnabled: Bool?
        public var ownerId: String?
        public var sort: String?
        public var page: Int64?

        public init(
            pageSize: Int64? = nil,
            category: String? = nil,
            gender: String? = nil,
            age: String? = nil,
            accent: String? = nil,
            language: String? = nil,
            locale: String? = nil,
            search: String? = nil,
            useCases: [String]? = nil,
            descriptives: [String]? = nil,
            featured: Bool? = nil,
            minNoticePeriodDays: Int64? = nil,
            includeCustomRates: Bool? = nil,
            includeLiveModerated: Bool? = nil,
            readerAppEnabled: Bool? = nil,
            ownerId: String? = nil,
            sort: String? = nil,
            page: Int64? = nil
        ) {
            self.pageSize = pageSize
            self.category = category
            self.gender = gender
            self.age = age
            self.accent = accent
            self.language = language
            self.locale = locale
            self.search = search
            self.useCases = useCases
            self.descriptives = descriptives
            self.featured = featured
            self.minNoticePeriodDays = minNoticePeriodDays
            self.includeCustomRates = includeCustomRates
            self.includeLiveModerated = includeLiveModerated
            self.readerAppEnabled = readerAppEnabled
            self.ownerId = ownerId
            self.sort = sort
            self.page = page
        }
    }
}
