public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dashboard: Dashboard.Interface, Sendable {
        public protocol Interface {
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAIDashboardSettingsResponseModel
            func update(_ request: ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAIDashboardSettingsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/settings/dashboard"
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/settings/dashboard"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var charts: [ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.Charts]?

        public init(charts: [ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.Charts]? = nil) {
            self.charts = charts
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update.Charts {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("criteria") { return .dashboardCriteriaChartModel(try ElevenLabs.DashboardCriteriaChartModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("data_collection") { return .dashboardDataCollectionChartModel(try ElevenLabs.DashboardDataCollectionChartModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("call_success") { return .dashboardCallSuccessChartModel(try ElevenLabs.DashboardCallSuccessChartModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dashboardCallSuccessChartModel(let value): try ElevenLabs.DashboardCallSuccessChartModel.coder.json(value)
                case .dashboardCriteriaChartModel(let value): try ElevenLabs.DashboardCriteriaChartModel.coder.json(value)
                case .dashboardDataCollectionChartModel(let value): try ElevenLabs.DashboardDataCollectionChartModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.Settings.Dashboard.Request.Update {
    public enum Charts: Hashable, Sendable, JSON.Coded {
        indirect case dashboardCallSuccessChartModel(ElevenLabs.DashboardCallSuccessChartModel)
        indirect case dashboardCriteriaChartModel(ElevenLabs.DashboardCriteriaChartModel)
        indirect case dashboardDataCollectionChartModel(ElevenLabs.DashboardDataCollectionChartModel)
        case other(JSON)
    }
}
