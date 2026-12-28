public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentAuthConnectionLocator: Hashable, Sendable, JSON.Coded {
        public var envVarLabel: String

        public init(envVarLabel: String) {
            self.envVarLabel = envVarLabel
        }
    }
}
