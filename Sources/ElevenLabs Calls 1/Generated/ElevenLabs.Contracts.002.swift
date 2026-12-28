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

extension ElevenLabsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voices: Voices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts.API.V2.Voices.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoicesV2ResponseModel
        }
    }
}

extension ElevenLabsContracts.API.V2.Voices: HTTP.Interface {}

extension ElevenLabsContracts.API.V2.Voices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/voices"
        HTTP.Query.form(ElevenLabsContracts.API.V2.Voices.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts.API.V2.Voices {
    public enum Request {}
}

extension ElevenLabsContracts.API.V2.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var nextPageToken: String?
        public var pageSize: Int64?
        public var search: String?
        public var sort: String?
        public var sortDirection: String?
        public var voiceType: String?
        public var category: String?
        public var fineTuningState: String?
        public var collectionId: String?
        public var gender: String?
        public var age: String?
        public var language: [String]?
        public var accent: String?
        public var useCases: [String]?
        public var minNoticePeriodDays: Int64?
        public var includeCustomRates: Bool?
        public var includeLiveModerated: Bool?
        public var highQuality: Bool?
        public var includeTotalCount: Bool?
        public var voiceIds: [String]?

        public init(
            nextPageToken: String? = nil,
            pageSize: Int64? = nil,
            search: String? = nil,
            sort: String? = nil,
            sortDirection: String? = nil,
            voiceType: String? = nil,
            category: String? = nil,
            fineTuningState: String? = nil,
            collectionId: String? = nil,
            gender: String? = nil,
            age: String? = nil,
            language: [String]? = nil,
            accent: String? = nil,
            useCases: [String]? = nil,
            minNoticePeriodDays: Int64? = nil,
            includeCustomRates: Bool? = nil,
            includeLiveModerated: Bool? = nil,
            highQuality: Bool? = nil,
            includeTotalCount: Bool? = nil,
            voiceIds: [String]? = nil
        ) {
            self.nextPageToken = nextPageToken
            self.pageSize = pageSize
            self.search = search
            self.sort = sort
            self.sortDirection = sortDirection
            self.voiceType = voiceType
            self.category = category
            self.fineTuningState = fineTuningState
            self.collectionId = collectionId
            self.gender = gender
            self.age = age
            self.language = language
            self.accent = accent
            self.useCases = useCases
            self.minNoticePeriodDays = minNoticePeriodDays
            self.includeCustomRates = includeCustomRates
            self.includeLiveModerated = includeLiveModerated
            self.highQuality = highQuality
            self.includeTotalCount = includeTotalCount
            self.voiceIds = voiceIds
        }
    }
}
