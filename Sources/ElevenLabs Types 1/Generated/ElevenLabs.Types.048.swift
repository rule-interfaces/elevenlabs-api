import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardCriteriaChartModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.DashboardCriteriaChartModel.TypeValue.criteria)
        public let type: ElevenLabs.DashboardCriteriaChartModel.TypeValue
        public var criteriaId: String

        public init(name: String, criteriaId: String) {
            self.name = name
            self.criteriaId = criteriaId
            self.type = .criteria
        }

        private init(name: String, type: ElevenLabs.DashboardCriteriaChartModel.TypeValue, criteriaId: String) {
            self.name = name
            self.type = type
            self.criteriaId = criteriaId
        }
    }
}

extension ElevenLabs.DashboardCriteriaChartModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DashboardCriteriaChartModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case criteria
    }
}
