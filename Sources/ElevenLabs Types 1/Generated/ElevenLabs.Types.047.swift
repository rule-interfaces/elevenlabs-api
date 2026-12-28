import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardCallSuccessChartModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.DashboardCallSuccessChartModel.TypeValue.callSuccess)
        public let type: ElevenLabs.DashboardCallSuccessChartModel.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .callSuccess
        }

        private init(name: String, type: ElevenLabs.DashboardCallSuccessChartModel.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension ElevenLabs.DashboardCallSuccessChartModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DashboardCallSuccessChartModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case callSuccess = "call_success"
    }
}
