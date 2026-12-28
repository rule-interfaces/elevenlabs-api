public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopConversationTurnRequest: Hashable, Sendable, JSON.Coded {
        public var turnId: String?

        public init(turnId: String? = nil) {
            self.turnId = turnId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnCommentRequestModel: Hashable, Sendable, JSON.Coded {
        public var turnIndex: Int64
        public var comment: String

        public init(turnIndex: Int64, comment: String) {
            self.turnIndex = turnIndex
            self.comment = comment
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddKnowledgeBaseResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?

        public init(id: String, name: String, folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]? = nil) {
            self.id = id
            self.name = name
            self.folderPath = folderPath
        }
    }
}
