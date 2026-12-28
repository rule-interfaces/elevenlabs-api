public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariableAuthConnectionValue: Hashable, Sendable, JSON.Coded {
        public var authConnectionId: String

        public init(authConnectionId: String) {
            self.authConnectionId = authConnectionId
        }
    }
}
