public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseAgentDeploymentHistoryItem: Hashable, Sendable, JSON.Coded {
        public var results: [ElevenLabs.AgentDeploymentHistoryItem]
        public var meta: ElevenLabs.ListResponseMeta?

        public init(results: [ElevenLabs.AgentDeploymentHistoryItem], meta: ElevenLabs.ListResponseMeta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDeploymentRequest: Hashable, Sendable, JSON.Coded {
        public var requests: [ElevenLabs.AgentDeploymentRequestItem]

        public init(requests: [ElevenLabs.AgentDeploymentRequestItem]) {
            self.requests = requests
        }
    }
}
