public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowUpRequestCounts: Hashable, Sendable, JSON.Coded {
        public var requested: Int64
        public var requestedByDisposition: [String: Int64]
        public var distinctLeads: Int64

        public init(requested: Int64, requestedByDisposition: [String: Int64], distinctLeads: Int64) {
            self.requested = requested
            self.requestedByDisposition = requestedByDisposition
            self.distinctLeads = distinctLeads
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariableSecretValue: Hashable, Sendable, JSON.Coded {
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}
