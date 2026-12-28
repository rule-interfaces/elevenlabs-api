public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSpeechHistoryResponseModel: Hashable, Sendable, JSON.Coded {
        public var history: [ElevenLabs.SpeechHistoryItemResponseModel]
        public var hasMore: Bool
        public var lastHistoryItemId: String?
        public var scannedUntil: Int64?

        public init(history: [ElevenLabs.SpeechHistoryItemResponseModel], hasMore: Bool, lastHistoryItemId: String? = nil, scannedUntil: Int64? = nil) {
            self.history = history
            self.hasMore = hasMore
            self.lastHistoryItemId = lastHistoryItemId
            self.scannedUntil = scannedUntil
        }
    }
}
