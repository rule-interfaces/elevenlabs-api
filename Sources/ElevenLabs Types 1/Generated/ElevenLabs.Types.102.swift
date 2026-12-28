public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCommentResponseModel: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var createdAtUnixSecs: Int64
        public var ownerUserId: String?

        public init(comment: String, createdAtUnixSecs: Int64, ownerUserId: String? = nil) {
            self.comment = comment
            self.createdAtUnixSecs = createdAtUnixSecs
            self.ownerUserId = ownerUserId
        }
    }
}
