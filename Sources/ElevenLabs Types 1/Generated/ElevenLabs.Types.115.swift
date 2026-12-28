public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSuccessfulResponseExample: Hashable, Sendable, JSON.Coded {
        public var response: String
        public let type: ElevenLabs.AgentSuccessfulResponseExample.TypeValue

        public init(response: String) {
            self.response = response
            self.type = .success
        }

        private init(response: String, type: ElevenLabs.AgentSuccessfulResponseExample.TypeValue) {
            self.response = response
            self.type = type
        }
    }
}

extension ElevenLabs.AgentSuccessfulResponseExample.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AgentSuccessfulResponseExample {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
