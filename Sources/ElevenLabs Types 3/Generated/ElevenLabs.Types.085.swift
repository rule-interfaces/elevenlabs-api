public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesSearchResult: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var agentId: String
        public var transcriptIndex: Int64
        public var chunkText: String
        public var score: Double
        public var conversationStartTimeUnixSecs: Int64
        public var agentName: String?
        public var chunkHighlights: [ElevenLabs.SearchHighlightSegment]?

        public init(
            conversationId: String,
            agentId: String,
            transcriptIndex: Int64,
            chunkText: String,
            score: Double,
            conversationStartTimeUnixSecs: Int64,
            agentName: String? = nil,
            chunkHighlights: [ElevenLabs.SearchHighlightSegment]? = nil
        ) {
            self.conversationId = conversationId
            self.agentId = agentId
            self.transcriptIndex = transcriptIndex
            self.chunkText = chunkText
            self.score = score
            self.conversationStartTimeUnixSecs = conversationStartTimeUnixSecs
            self.agentName = agentName
            self.chunkHighlights = chunkHighlights
        }
    }
}
