public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConvAIDashboardSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var charts: [ElevenLabs.GetConvAIDashboardSettingsResponseModel.Charts]?

        public init(charts: [ElevenLabs.GetConvAIDashboardSettingsResponseModel.Charts]? = nil) {
            self.charts = charts
        }
    }
}

extension ElevenLabs.GetConvAIDashboardSettingsResponseModel.Charts {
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

extension ElevenLabs.GetConvAIDashboardSettingsResponseModel {
    public enum Charts: Hashable, Sendable, JSON.Coded {
        indirect case dashboardCallSuccessChartModel(ElevenLabs.DashboardCallSuccessChartModel)
        indirect case dashboardCriteriaChartModel(ElevenLabs.DashboardCriteriaChartModel)
        indirect case dashboardDataCollectionChartModel(ElevenLabs.DashboardDataCollectionChartModel)
        case other(JSON)
    }
}
