public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentOutputError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: String
        public var message: String

        public init(type: String, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}
