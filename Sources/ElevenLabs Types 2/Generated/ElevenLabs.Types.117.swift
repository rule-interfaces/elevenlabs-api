public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolMockConfig: Hashable, Sendable, JSON.Coded {
        public var defaultReturnValue: String?
        public var defaultIsError: Bool?

        public init(defaultReturnValue: String? = nil, defaultIsError: Bool? = nil) {
            self.defaultReturnValue = defaultReturnValue
            self.defaultIsError = defaultIsError
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnCommentResponseModel: Hashable, Sendable, JSON.Coded {
        public var turnIndex: Int64
        public var comment: String
        public var createdAtUnixSecs: Int64
        public var ownerUserId: String?

        public init(turnIndex: Int64, comment: String, createdAtUnixSecs: Int64, ownerUserId: String? = nil) {
            self.turnIndex = turnIndex
            self.comment = comment
            self.createdAtUnixSecs = createdAtUnixSecs
            self.ownerUserId = ownerUserId
        }
    }
}
