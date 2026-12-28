public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDeploymentRequestItem: Hashable, Sendable, JSON.Coded {
        public var branchId: String
        public var deploymentStrategy: ElevenLabs.AgentDeploymentPercentageStrategy

        public init(branchId: String, deploymentStrategy: ElevenLabs.AgentDeploymentPercentageStrategy) {
            self.branchId = branchId
            self.deploymentStrategy = deploymentStrategy
        }
    }
}
