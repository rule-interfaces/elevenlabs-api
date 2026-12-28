public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CharacterStats: CharacterStats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.UsageCharactersResponseModel
        }
    }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/usage/character-stats"
        HTTP.Query.form(ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startUnix: Int64
        public var endUnix: Int64
        public var includeWorkspaceMetrics: Bool?
        public var breakdownType: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.BreakdownType?
        public var aggregationInterval: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.AggregationInterval?
        public var aggregationBucketSize: Int64?
        public var metric: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.Metric?

        public init(
            startUnix: Int64,
            endUnix: Int64,
            includeWorkspaceMetrics: Bool? = nil,
            breakdownType: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.BreakdownType? = nil,
            aggregationInterval: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.AggregationInterval? = nil,
            aggregationBucketSize: Int64? = nil,
            metric: ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.Metric? = nil
        ) {
            self.startUnix = startUnix
            self.endUnix = endUnix
            self.includeWorkspaceMetrics = includeWorkspaceMetrics
            self.breakdownType = breakdownType
            self.aggregationInterval = aggregationInterval
            self.aggregationBucketSize = aggregationBucketSize
            self.metric = metric
        }
    }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.BreakdownType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.AggregationInterval {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery {
    public enum BreakdownType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case voice
        case voiceMultiplier = "voice_multiplier"
        case user
        case groups
        case apiKeys = "api_keys"
        case allApiKeys = "all_api_keys"
        case productType = "product_type"
        case model
        case resource
        case requestQueue = "request_queue"
        case region
        case subresourceId = "subresource_id"
        case reportingWorkspaceId = "reporting_workspace_id"
        case hasApiKey = "has_api_key"
        case requestSource = "request_source"
    }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery {
    public enum AggregationInterval: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hour
        case day
        case week
        case month
        case cumulative
    }
}

extension ElevenLabsContracts4.V1.Usage.CharacterStats.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case credits
        case ttsCharacters = "tts_characters"
        case minutesUsed = "minutes_used"
        case requestCount = "request_count"
        case ttfbAvg = "ttfb_avg"
        case ttfbP95 = "ttfb_p95"
        case fiatUnitsSpent = "fiat_units_spent"
        case concurrency
        case concurrencyAverage = "concurrency_average"
    }
}
