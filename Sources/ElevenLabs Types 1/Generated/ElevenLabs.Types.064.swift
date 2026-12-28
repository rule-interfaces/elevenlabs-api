public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariableSecretValueRequest: Hashable, Sendable, JSON.Coded {
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariableAuthConnectionValueRequest: Hashable, Sendable, JSON.Coded {
        public var authConnectionId: String

        public init(authConnectionId: String) {
            self.authConnectionId = authConnectionId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var updatedAtUnixSecs: Int64?
        public var createdByUserId: String?

        public init(name: String, updatedAtUnixSecs: Int64? = nil, createdByUserId: String? = nil) {
            self.name = name
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.createdByUserId = createdByUserId
        }
    }
}
