public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64

        public init(createdAtUnixSecs: Int64, updatedAtUnixSecs: Int64) {
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
        }
    }
}
