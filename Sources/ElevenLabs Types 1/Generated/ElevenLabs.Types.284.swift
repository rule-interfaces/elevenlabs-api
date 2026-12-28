public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryMultivoiceMessagePartModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var voiceLabel: String?
        public var timeInCallSecs: Int64?

        public init(text: String, voiceLabel: String? = nil, timeInCallSecs: Int64? = nil) {
            self.text = text
            self.voiceLabel = voiceLabel
            self.timeInCallSecs = timeInCallSecs
        }
    }
}
