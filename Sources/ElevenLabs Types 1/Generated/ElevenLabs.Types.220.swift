import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDeploymentPercentageStrategy: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.AgentDeploymentPercentageStrategy.TypeValue.percentage)
        public let type: ElevenLabs.AgentDeploymentPercentageStrategy.TypeValue
        public var trafficPercentage: Double

        public init(trafficPercentage: Double) {
            self.trafficPercentage = trafficPercentage
            self.type = .percentage
        }

        private init(type: ElevenLabs.AgentDeploymentPercentageStrategy.TypeValue, trafficPercentage: Double) {
            self.type = type
            self.trafficPercentage = trafficPercentage
        }
    }
}

extension ElevenLabs.AgentDeploymentPercentageStrategy.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentDeploymentPercentageStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}
