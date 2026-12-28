import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardDataCollectionChartModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Absent(ElevenLabs.DashboardDataCollectionChartModel.TypeValue.dataCollection)
        public let type: ElevenLabs.DashboardDataCollectionChartModel.TypeValue
        public var dataCollectionId: String

        public init(name: String, dataCollectionId: String) {
            self.name = name
            self.dataCollectionId = dataCollectionId
            self.type = .dataCollection
        }

        private init(name: String, type: ElevenLabs.DashboardDataCollectionChartModel.TypeValue, dataCollectionId: String) {
            self.name = name
            self.type = type
            self.dataCollectionId = dataCollectionId
        }
    }
}

extension ElevenLabs.DashboardDataCollectionChartModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DashboardDataCollectionChartModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataCollection = "data_collection"
    }
}
