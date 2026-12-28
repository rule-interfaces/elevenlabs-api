public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationTagResponseModel: Hashable, Sendable, JSON.Coded {
        public var tagId: String
        public var workspaceId: String
        public var ownerUserId: String
        public var title: String
        public var createdAtUnixSecs: Int64
        public var description: String?

        public init(tagId: String, workspaceId: String, ownerUserId: String, title: String, createdAtUnixSecs: Int64, description: String? = nil) {
            self.tagId = tagId
            self.workspaceId = workspaceId
            self.ownerUserId = ownerUserId
            self.title = title
            self.createdAtUnixSecs = createdAtUnixSecs
            self.description = description
        }
    }
}
