public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FollowupContextPolicy: Hashable, Sendable, JSON.Coded {
        public var callType: Bool?
        public var previousConversationId: Bool?
        public var previousSummary: Bool?
        public var previousTranscript: Bool?

        public init(callType: Bool? = nil, previousConversationId: Bool? = nil, previousSummary: Bool? = nil, previousTranscript: Bool? = nil) {
            self.callType = callType
            self.previousConversationId = previousConversationId
            self.previousSummary = previousSummary
            self.previousTranscript = previousTranscript
        }
    }
}
