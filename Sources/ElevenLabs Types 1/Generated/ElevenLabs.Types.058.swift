public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIDynamicVariable: Hashable, Sendable, JSON.Coded {
        public var variableName: String

        public init(variableName: String) {
            self.variableName = variableName
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIEnvVarLocator: Hashable, Sendable, JSON.Coded {
        public var envVarLabel: String

        public init(envVarLabel: String) {
            self.envVarLabel = envVarLabel
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthConnectionLocator: Hashable, Sendable, JSON.Coded {
        public var authConnectionId: String

        public init(authConnectionId: String) {
            self.authConnectionId = authConnectionId
        }
    }
}
