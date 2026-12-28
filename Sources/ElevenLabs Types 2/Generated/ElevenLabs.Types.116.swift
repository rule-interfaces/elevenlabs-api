public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentSummaryResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var name: String
        public var voiceId: String
        public var tags: [String]
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var lastCallTimeUnixSecs: Int64?
        public var archived: Bool?

        public init(
            agentId: String,
            name: String,
            voiceId: String,
            tags: [String],
            createdAtUnixSecs: Int64,
            updatedAtUnixSecs: Int64,
            accessInfo: ElevenLabs.ResourceAccessInfo,
            lastCallTimeUnixSecs: Int64? = nil,
            archived: Bool? = nil
        ) {
            self.agentId = agentId
            self.name = name
            self.voiceId = voiceId
            self.tags = tags
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.accessInfo = accessInfo
            self.lastCallTimeUnixSecs = lastCallTimeUnixSecs
            self.archived = archived
        }
    }
}
