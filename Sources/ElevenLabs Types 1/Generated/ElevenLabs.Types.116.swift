public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentFailureResponseExample: Hashable, Sendable, JSON.Coded {
        public var response: String
        public let type: ElevenLabs.AgentFailureResponseExample.TypeValue

        public init(response: String) {
            self.response = response
            self.type = .failure
        }

        private init(response: String, type: ElevenLabs.AgentFailureResponseExample.TypeValue) {
            self.response = response
            self.type = type
        }
    }
}

extension ElevenLabs.AgentFailureResponseExample.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentFailureResponseExample {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}
